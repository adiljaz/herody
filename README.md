# Todo App - Herody Flutter Assignment

A comprehensive To-Do List application built with Flutter and Firebase as part of the Herody Flutter Developer hiring task.

## Features Implemented

### Authentication
- **Email/Password Authentication**: Users can sign up and log in using email and password
- **Google Sign-In**: Optional Google authentication for quick access
- **Password Reset**: Users can reset their password via email
- **Secure Session Management**: Automatic session handling with Firebase Auth

### Task Management
- **View Tasks**: Clean, organized list view of all tasks
- **Add Tasks**: Simple form to create new tasks with title and optional description
- **Edit Tasks**: Update existing task information
- **Mark as Complete**: Toggle task completion status
- **Delete Tasks**: Remove unwanted tasks with confirmation dialog
- **Task Filtering**: Filter tasks by All, Pending, or Completed status

### Database Integration
- **Firebase Realtime Database**: Real-time synchronization across devices
- **REST API Integration**: Direct database operations for task management
- **User Data Isolation**: Each user's tasks are securely separated

### State Management
- **Provider Pattern**: Clean and efficient state management using Provider
- **Authentication State**: Real-time auth state tracking
- **Task State**: Reactive task list updates

### User Interface
- **Material Design 3**: Modern, clean UI following Material Design guidelines
- **Responsive Design**: Adapts to different screen sizes and orientations
- **Task Statistics**: Visual cards showing total, pending, and completed tasks
- **Error Handling**: User-friendly error messages and loading states

## Technical Implementation

### Architecture
- **MVVM Pattern**: Clean separation of concerns
- **Service Layer**: Dedicated services for Auth and Database operations
- **Provider State Management**: Reactive state updates
- **Firebase Integration**: Core Firebase services for backend

### Key Packages
- `firebase_core`: Firebase initialization
- `firebase_auth`: Authentication services
- `firebase_database`: Realtime database
- `provider`: State management
- `google_sign_in`: Google authentication
- `uuid`: Unique ID generation

### Project Structure
```
lib/
├── main.dart                 # App entry point
├── firebase_options.dart     # Firebase configuration
├── models/
│   └── task.dart            # Task data model
├── services/
│   ├── auth_service.dart    # Authentication logic
│   └── database_service.dart # Database operations
├── providers/
│   ├── auth_provider.dart   # Auth state management
│   └── task_provider.dart   # Task state management
└── screens/
    ├── auth/
    │   ├── login_screen.dart
    │   └── register_screen.dart
    └── task/
        ├── task_list_screen.dart
        ├── add_task_screen.dart
        └── edit_task_screen.dart
```

## Setup Instructions

### Prerequisites
- Flutter SDK (>=3.11.0)
- Firebase project with:
  - Authentication enabled (Email/Password and Google)
  - Realtime Database configured

### Installation
1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Configure Firebase:
   - Add your Firebase configuration to `lib/firebase_options.dart`
   - Update Android/iOS configuration files as needed
4. Run the app:
   ```bash
   flutter run
   ```

## Firebase Configuration

### Required Firebase Services
1. **Authentication**:
   - Email/Password sign-in method
   - Google sign-in method (optional)
2. **Realtime Database**:
   - Create database with default rules
   - Update database URL in firebase_options.dart

### Security Rules (Realtime Database)
```json
{
  "rules": {
    "users": {
      "$uid": {
        ".read": "$uid === auth.uid",
        ".write": "$uid === auth.uid"
      }
    }
  }
}
```

## Usage

1. **Launch the App**: Open the app on your device or emulator
2. **Sign Up**: Create a new account with email/password or use Google Sign-In
3. **Add Tasks**: Tap the + button to create new tasks
4. **Manage Tasks**: 
   - Tap checkbox to mark complete/incomplete
   - Tap menu (⋮) to edit or delete tasks
   - Use filter chips to view specific task categories
5. **View Statistics**: Check task counts at the top of the screen

## Testing

The app has been tested for:
- User registration and login
- Task CRUD operations
- Real-time data synchronization
- Authentication state persistence
- Error handling and user feedback
- Responsive UI on different screen sizes

## APK Generation

To generate the APK file:
```bash
flutter build apk --release
```

The APK will be generated in `build/app/outputs/flutter-apk/app-release.apk`

## Submission Details

- **GitHub Repository**: Complete source code available
- **APK File**: Ready for installation and testing
- **Firebase Integration**: Fully configured with real-time database
- **State Management**: Efficient Provider-based state management
- **Responsive Design**: Works on various screen sizes

## Future Enhancements

- Push notifications for task reminders
- Task categories and tags
- Dark mode support
- Offline data caching
- Task search functionality
- Task priority levels

---

**Built with for Herody Flutter Developer Assignment**
