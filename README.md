Accessing Devices in Flutter

This Flutter project demonstrates how to access and manage various device features such as camera, gallery, background notifications, and orientation lock. It provides practical implementation of device permissions and native feature integration for mobile apps.

🚀 Features

Camera Access – Capture photos directly using the device’s camera.

Gallery Access – Select and upload images from the gallery.

Background Notifications – Display and manage notifications even when the app runs in the background.

Orientation Lock – Restrict the app to portrait mode to maintain layout stability.

🧰 Files Overview
File	Description
camera_access.dart	Handles camera permissions and image capturing functionality.
gallery_access.dart	Allows users to pick images from the gallery securely.
background_notification.dart	Implements local background notifications.
orientation_lock.dart	Restricts the app to a fixed orientation (portrait).
⚙️ Setup Instructions

Clone this repository

git clone https://github.com/yourusername/accessing_devices.git
cd accessing_devices


Install dependencies

flutter pub get


Run the app

flutter run

🧩 Requirements

Flutter SDK (latest stable)

Android SDK 34+

Permissions configured in AndroidManifest.xml for camera, storage, and notifications
