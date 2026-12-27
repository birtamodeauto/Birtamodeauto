# Birtamod Auto — Flutter prototype

This is an initial Android UI prototype for the Birtamod Auto ride-booking concept.

## Business rules configured
- Service area: Birtamod and nearby areas
- Fare: NPR 40 per km (prototype estimate)
- Company commission: 10%
- Payment: cash only

## Included prototype screens
- Customer booking screen with editable pickup/destination and demo distance slider
- Driver demo screen with sample booking accept/reject actions
- Admin dashboard with sample driver, booking and commission figures

## Important limitations
This is a UI prototype, not a live ride-hailing service. It does not yet include:
- Real GPS routing or Google Maps API integration
- Customer/driver phone OTP authentication
- Live driver location or matching
- Cloud database, push notifications or production admin login
- Real cash collection/commission ledger
- App signing or Play Store publication

The displayed driver counts, bookings and revenue are sample values only.

## Run locally
1. Install Flutter SDK and Android Studio.
2. Extract this folder.
3. In this folder run:
   - `flutter pub get`
   - `flutter run`
4. To build an Android APK after configuring Flutter:
   - `flutter build apk --release`

A production version needs a Firebase project, Google Maps API key, secure backend rules,
admin authentication, privacy policy, terms, and testing with local drivers.
