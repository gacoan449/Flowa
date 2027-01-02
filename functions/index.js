const functions = require('firebase-functions');
const admin = require('firebase-admin');
const speech = require('@google-cloud/speech');
const {Storage} = require('@google-cloud/storage');

admin.initializeApp();
const client = new speech.SpeechClient();
const storage = new Storage();

exports.transcribeAudio = functions.storage.object().onFinalize(async (object) => {
  const filePath = object.name;
  
  // Hanya proses file di folder voice_notes/
  if (!filePath || !filePath.startsWith('voice_notes/')) return null;

  const file = storage.bucket(object.bucket).file(filePath);
  const audio = {
    uri: `gs://${object.bucket}/${filePath}`,
  };

  const config = {
    encoding: 'LINEAR16', // Sesuaikan dengan format rekaman Flutter
    sampleRateHertz: 16000,
    languageCode: 'id-ID',
  };

  const request = {audio, config};

  try {
    const [response] = await client.recognize(request);
    const transcription = response.results
      .map(result => result.alternatives[0].transcript)
      .join('\n');

    // Simpan transkrip ke Firestore (asumsi path dokumen tersimpan di metadata file)
    if (object.metadata && object.metadata.messageId) {
        const messageId = object.metadata.messageId; 
        await admin.firestore().collection('messages').doc(messageId).update({
          transcription: transcription
        });
    }
  } catch (error) {
    console.error('Error transcribing:', error);
  }
});
