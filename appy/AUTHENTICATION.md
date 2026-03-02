# Authentication System Documentation

## Overview
The Appy Notes app now includes a complete authentication system with login and signup screens.

## Project Structure

```
lib/
├── main.dart                    # App entry point with AuthFlow
├── screens/
│   ├── login_screen.dart        # Login UI and logic
│   └── signup_screen.dart       # Signup UI and logic
├── providers/
│   └── auth_provider.dart       # Authentication state management
└── services/
    └── api.dart                 # API service for auth endpoints
```

## Key Components

### 1. **AuthProvider** (`lib/providers/auth_provider.dart`)
- State management using `ChangeNotifier`
- Manages authentication state (`isAuthenticated`, `isLoading`)
- Handles login, signup, and logout operations
- Automatically checks for existing token on app startup

### 2. **LoginScreen** (`lib/screens/login_screen.dart`)
- Clean login UI with email and password fields
- Form validation
- Loading state during authentication
- Navigation link to signup screen
- Password visibility toggle

### 3. **SignupScreen** (`lib/screens/signup_screen.dart`)
- Account creation form
- Email, password, and confirm password fields
- Password validation (minimum 6 characters)
- Password confirmation matching
- Navigation link to login screen
- Password visibility toggles

### 4. **AuthFlow** (in `main.dart`)
- Main widget managing authentication flow
- PageView for smooth transitions between login/signup
- Automatic redirect to home page when authenticated
- Loading indicator while checking auth status

## Features

✅ **Email & Password Authentication**
- Secure password storage using FlutterSecureStorage
- Token-based authentication

✅ **Form Validation**
- Email format validation
- Password length requirements (min 6 characters)
- Confirm password matching

✅ **User Experience**
- Loading states during API calls
- Error messages displayed as SnackBars
- Password visibility toggle
- Smooth screen transitions
- Loading indicator on app startup

✅ **Session Management**
- Automatic token persistence
- Session restoration on app launch
- Secure logout functionality

## Authentication Flow

```
App Start
    ↓
Check Stored Token
    ↓
    ├─→ Token Valid → Show Home Page
    │
    └─→ No Token → Show Login/Signup Screens
            ↓
        Login/Signup
            ↓
        Success → Save Token → Show Home Page
            ↓
        Error → Show Error Message → Stay on Auth Screen
```

## API Integration

The app uses the following API endpoints (configured in `services/api.dart`):
- `POST /auth/signup` - Create new account
- `POST /auth/login` - Login user
- Tokens are stored securely and sent with requests

## Home Page

After successful authentication, users see:
- Welcome message
- Logout button (with confirmation)
- Add Note FAB (prototype)

## Customization

### Change API Base URL
Edit `lib/services/api.dart`:
```dart
static const String baseUrl = 'http://10.0.2.2:4000'; // Android emulator
// or
static const String baseUrl = 'http://localhost:4000'; // Web/Desktop
```

### Modify App Branding
- Update app title in `main.dart`
- Change colors in theme configuration
- Update icon and text in screens

### Add Additional Fields
Edit signup and login screens to add more form fields as needed.

## Dependencies

- `provider: ^6.1.0` - State management
- `flutter_secure_storage: ^9.2.2` - Secure token storage
- `http: ^1.2.2` - API calls

## Future Enhancements

- [ ] Password reset functionality
- [ ] Social login integration
- [ ] Email verification
- [ ] Two-factor authentication
- [ ] Biometric authentication
- [ ] Remember me functionality
