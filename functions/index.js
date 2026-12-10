const { onDocumentCreated } = require("firebase-functions/v2/firestore");
const { setGlobalOptions } = require("firebase-functions/v2/options");
const admin = require("firebase-admin");

admin.initializeApp();

// تحكم في عدد الـ instances (اختياري)
setGlobalOptions({ maxInstances: 10 });

// Function: لما يتضاف منتج جديد في Collection اسمها "products"
exports.sendNewProductNotification = onDocumentCreated("Products/{productId}", async (event) => {
  try {
    const product = event.data.data() || {};
    const title = product.name || product.title || "🛍️ منتج جديد";
    const body = product.description
      ? product.description
      : `${title} متاح الآن في ابن العز!`;

    const payload = {
      notification: {
        title: title,
        body: body,
      },
      data: {
        productId: event.params.productId || "",
      },
    };

    // إرسال لجميع المشتركين في topic "allUsers"
    await admin.messaging().sendToTopic("allUsers", payload);
    console.log("✅ Notification sent for productId:", event.params.productId);
  } catch (err) {
    console.error("❌ Error sending notification:", err);
  }
});
