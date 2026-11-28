# Where to Enter App Store Connect Information

## Overview
This guide shows you exactly where to enter screenshots, demo accounts, and other information in App Store Connect.

---

## 🌐 Access App Store Connect

1. Go to: **https://appstoreconnect.apple.com**
2. Sign in with your Apple Developer account
3. Click **"My Apps"**
4. Click **"serveaso"** (your app)

---

## 📱 Where to Upload Screenshots

### Location in App Store Connect:

```
serveaso (your app)
  └── [Select version] "1.0 Prepare for Submission" (or "+ Version")
      └── Scroll down to "App Previews and Screenshots"
```

### Step-by-Step:

1. **Click on your app** ("serveaso")
2. **Click the version** you're preparing (e.g., "1.0 Prepare for Submission")
   - If no version exists, click **"+ Version"** to create one
3. **Scroll down** to the section **"App Previews and Screenshots"**
4. You'll see device size options:
   ```
   📱 6.9" Display (iPhone 16 Pro Max)
   📱 6.7" Display (iPhone 15 Pro Max, 15 Plus, 14 Pro Max)
   📱 6.5" Display (iPhone 11 Pro Max, XS Max)
   📱 6.1" Display (iPhone 15, 14, 13)
   📱 5.5" Display (iPhone 8 Plus)
   ```

5. **Click on a device size** (e.g., "6.7" Display")
6. **Click the "+" button** under "App Previews" or "Screenshots"
7. **Drag and drop your screenshots**:
   - From: `~/Downloads/appstore-ready/iphone-sizes/6.7-inch/`
   - Files: 01-home.png, 02-bookings.png, 03-wallet.png, 04-account.png, 05-settings.png
8. **Arrange order** by dragging (home screen should be first)
9. Click **"Save"** (top right)

### Screenshot Section Looks Like:

```
┌─────────────────────────────────────────────────────────┐
│ App Previews and Screenshots                             │
├─────────────────────────────────────────────────────────┤
│                                                           │
│ 📱 6.7" Display (1290 x 2796)                            │
│    ┌─────┐  ┌─────┐  ┌─────┐  ┌─────┐  ┌─────┐         │
│    │  +  │  │     │  │     │  │     │  │     │         │
│    └─────┘  └─────┘  └─────┘  └─────┘  └─────┘         │
│    Click to add screenshots or drag here                 │
│                                                           │
│ 📱 6.5" Display (1242 x 2688)                            │
│    [Same as above]                                        │
└─────────────────────────────────────────────────────────┘
```

---

## 🎬 Where to Upload App Preview Video (Optional)

### Location:
**Same section as screenshots** - "App Previews and Screenshots"

### Steps:
1. In the same section, before the screenshots area
2. Click **"+"** under **"App Preview"** (not "Screenshots")
3. Upload your video file (.mov, .mp4, or .m4v)
4. Select a **poster frame** (thumbnail image)
5. Click **"Save"**

---

## 👤 Where to Enter Demo Account Information

### Location in App Store Connect:

```
serveaso (your app)
  └── [Select version] "1.0 Prepare for Submission"
      └── Scroll to "App Review Information" section
```

### Step-by-Step:

1. **Click on your app** ("serveaso")
2. **Click the version** (e.g., "1.0 Prepare for Submission")
3. **Scroll down** to **"App Review Information"** section
4. Look for **"Sign-in required"**
5. **Toggle ON** the switch "Sign-in required"
6. Two new fields will appear:
   - **Username**: Enter `reviewer@serveaso.com` (or your demo email)
   - **Password**: Enter the demo account password
7. Scroll down to **"Notes"** (optional but recommended)
8. Add instructions for the reviewer (see template below)
9. Click **"Save"** (top right)

### App Review Information Section Looks Like:

```
┌─────────────────────────────────────────────────────────┐
│ App Review Information                                   │
├─────────────────────────────────────────────────────────┤
│                                                           │
│ Sign-in required: [Toggle: ON ✓]                        │
│                                                           │
│ Username: [reviewer@serveaso.com    ]                   │
│ Password: [••••••••••••••••••••    ]                   │
│                                                           │
│ ─────────────────────────────────────                    │
│                                                           │
│ Notes (Optional)                                         │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ Demo Account Instructions:                           │ │
│ │                                                       │ │
│ │ Email: reviewer@serveaso.com                         │ │
│ │ Password: [provided above]                           │ │
│ │                                                       │ │
│ │ Test Flow:                                           │ │
│ │ 1. Login with provided credentials                   │ │
│ │ 2. Browse services on home screen                    │ │
│ │ 3. Select "Home Cook" service                        │ │
│ │ 4. Complete a test booking                           │ │
│ │                                                       │ │
│ │ Note: Demo account has test wallet balance.          │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                           │
│ ─────────────────────────────────────────────────────    │
│                                                           │
│ Contact Information                                      │
│ First Name: [Your First Name   ]                        │
│ Last Name:  [Your Last Name    ]                        │
│ Phone:      [+91 XXXXXXXXXX    ]                        │
│ Email:      [your@email.com    ]                        │
│                                                           │
└─────────────────────────────────────────────────────────┘
```

---

## 📝 Notes Template for Reviewers

Copy and paste this into the **"Notes"** field:

```
Demo Account for Review
=======================

Credentials:
Email: reviewer@serveaso.com
Password: [your demo password]

App Overview:
ServEaso connects customers with verified home service providers (cooks, maids, caregivers).

Test Instructions:
1. Login using the credentials above
2. Grant location permission when prompted
3. Browse available services on the home screen
4. Tap "Home Cook" to view service details
5. Select a provider and choose date/time
6. Complete booking (demo account has test balance)
7. View booking status in "My Bookings" tab
8. Check wallet and transaction history

Key Features to Test:
• Service browsing and filtering
• Provider selection with ratings
• Real-time booking flow
• Wallet and payment integration
• Multi-language support (Settings → Language)

Note: This is a production app with real service providers. 
The demo account is pre-configured with test data for review purposes.

For questions, contact: [your-email@serveaso.com]
```

---

## 📄 Where to Enter App Description

### Location:

```
serveaso (your app)
  └── [Select version] "1.0 Prepare for Submission"
      └── Under version name, see fields for description
```

### Fields to Fill:

1. **Description** (4000 characters max)
   - Main text that appears in the App Store
   - Use the template from `APP_STORE_SUBMISSION_CHECKLIST.md`

2. **Promotional Text** (170 characters)
   - Appears at the top, can be updated without review
   - Short tagline about your app

3. **Keywords** (100 characters, comma-separated)
   - Used for App Store search
   - Example: `home services,maid,cook,nanny,caregiver,cleaning`

4. **What's New** (4000 characters)
   - Describes this version's changes
   - For version 1.1.0

### Description Section Looks Like:

```
┌─────────────────────────────────────────────────────────┐
│ [Version] 1.0                                            │
├─────────────────────────────────────────────────────────┤
│                                                           │
│ Promotional Text (170 characters)                        │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ Book verified home cooks, maids, and caregivers     │ │
│ │ instantly! Real-time tracking, secure payments...   │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                           │
│ Description (4000 characters)                            │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ Book trusted household help in minutes!             │ │
│ │                                                       │ │
│ │ ServEaso connects you with verified home service    │ │
│ │ professionals including:                             │ │
│ │ • Home Cooks - Delicious home-cooked meals          │ │
│ │ • Cleaning Help - Spotless homes, hassle-free       │ │
│ │ ...                                                  │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                           │
│ Keywords (100 characters, comma-separated)               │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ home services,maid,cook,nanny,caregiver,cleaning... │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                           │
│ What's New in This Version (4000 characters)             │
│ ┌─────────────────────────────────────────────────────┐ │
│ │ • Enhanced booking experience                        │ │
│ │ • Improved service provider tracking                 │ │
│ │ • Multi-language support                             │ │
│ └─────────────────────────────────────────────────────┘ │
│                                                           │
└─────────────────────────────────────────────────────────┘
```

---

## 🏢 Where to Enter Support URLs

### Location:

```
serveaso (your app)
  └── App Information (left sidebar)
```

### Steps:

1. Click **"App Information"** in the left sidebar (under "General")
2. Scroll to **"General Information"** section
3. Fill in:
   - **Support URL** (required): https://www.serveaso.com/support
   - **Marketing URL** (optional): https://www.serveaso.com
   - **Privacy Policy URL** (required): Already filled ✓

---

## 🎯 Where to Select Build

### Location:

```
serveaso (your app)
  └── [Select version] "1.0 Prepare for Submission"
      └── "Build" section (usually at top)
```

### Steps:

1. Click on your version (e.g., "1.0 Prepare for Submission")
2. Find the **"Build"** section (near the top)
3. Click the **"+"** icon or **"Select a build before you submit your app"**
4. Wait for builds to load
5. Select the latest build: **1.1.0 (325)** or higher
6. Click **"Done"**

**Note**: The build must show "Ready to Test" status. If processing, wait before selecting.

---

## 🔢 Where to Complete Age Rating

### Location:

```
serveaso (your app)
  └── [Select version] "1.0 Prepare for Submission"
      └── "Age Rating" section
```

### Steps:

1. Scroll to **"Age Rating"** section
2. Click **"Edit"**
3. Answer the questionnaire:
   - Violence: None
   - Sexual Content: None
   - Profanity: None
   - User Generated Content: Yes (reviews)
   - Location Services: Yes
   - etc.
4. Click **"Done"**
5. Your rating will be calculated (likely 4+ or 9+)

---

## 📧 Where to Enter Contact Information

### Location:

**Two places** where you need contact info:

### 1. App Review Information (for reviewers only)
```
serveaso → [Version] → App Review Information → Contact Information
```

Enter:
- First Name
- Last Name
- Phone Number
- Email Address

**This is ONLY for Apple reviewers** - not shown to users.

### 2. App Privacy (for users)
```
serveaso → App Information → App Privacy
```

Already configured ✓

---

## ✅ Complete Checklist of Sections

### Must Fill Before Submission:

| Section | Location | Required? | Status |
|---------|----------|-----------|--------|
| **Screenshots** | Version → App Previews and Screenshots | ✅ Yes | 📸 Ready |
| **App Preview Video** | Same as screenshots | ⚪ Optional | - |
| **Description** | Version → Description fields | ✅ Yes | ⏳ To Do |
| **Keywords** | Version → Keywords | ✅ Yes | ⏳ To Do |
| **What's New** | Version → What's New | ✅ Yes | ⏳ To Do |
| **Demo Account** | Version → App Review Information | ✅ Yes (if sign-in required) | ⏳ To Do |
| **Notes for Reviewer** | Version → App Review Information → Notes | ⚪ Optional (recommended) | ⏳ To Do |
| **Contact Info** | Version → App Review Information | ✅ Yes | ⏳ To Do |
| **Build** | Version → Build section | ✅ Yes | ⏳ Upload first |
| **Age Rating** | Version → Age Rating | ✅ Yes | ⏳ To Do |
| **Support URL** | App Information → General | ✅ Yes | ⏳ To Do |
| **Privacy Policy** | App Information → General | ✅ Yes | ✅ Done |

---

## 🚀 Navigation Quick Reference

**Main Navigation Path:**
```
App Store Connect Home
  → My Apps
    → serveaso
      → 1.0 Prepare for Submission (or + Version)
        ├── [Top Section]
        │   ├── Build (select build here)
        │   └── Version Information
        │
        ├── [Middle Section - Scroll Down]
        │   ├── App Previews and Screenshots 📸
        │   ├── Description Fields 📝
        │   └── What's New
        │
        └── [Bottom Section - Scroll More]
            ├── App Review Information 👤
            ├── Version Release
            └── Age Rating 🔢
```

**Left Sidebar:**
```
General
  ├── App Information (URLs, basic info)
  ├── App Privacy (already done ✓)
  └── Pricing and Availability

Features
  └── In-App Purchases (if applicable)

TestFlight (for testing)
  ├── Internal Testing
  └── External Testing
```

---

## 💡 Pro Tips

1. **Save frequently** - Click "Save" (top right) after each section
2. **Red exclamation marks** - Indicate missing required fields
3. **Can't submit?** - Check all sections for red marks
4. **Build not appearing?** - Wait for it to process (can take 1-2 hours)
5. **Preview before submitting** - Review everything carefully
6. **Demo account** - Test it yourself before submitting!

---

## 📱 Mobile App Store Connect App

You can also use the **App Store Connect mobile app** on your iPhone:

1. Download "App Store Connect" from the App Store
2. Sign in
3. Select your app
4. Most fields are editable from the app
5. Screenshots easier to upload from Mac though

---

## ❓ Can't Find Something?

If you can't find a specific field:

1. **Check the left sidebar** for section names
2. **Scroll down** - many fields are below the fold
3. **Look for tabs** at the top (Distribution, Analytics, TestFlight)
4. **Red exclamation marks** show missing required fields
5. **Click "Submit for Review"** - it will tell you what's missing

---

## Summary

**Screenshots & Video**: Version → Scroll to "App Previews and Screenshots"
**Demo Account**: Version → Scroll to "App Review Information"
**Description/Keywords**: Version → Middle section (description fields)
**Build Selection**: Version → Top section "Build"
**Age Rating**: Version → Bottom section "Age Rating"
**URLs**: App Information (left sidebar) → General Information

Good luck with your submission! 🚀
