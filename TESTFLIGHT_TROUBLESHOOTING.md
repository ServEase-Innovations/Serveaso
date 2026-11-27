# TestFlight Build Not Appearing - Troubleshooting Guide

## Issue
After version change to 1.0.0, new builds upload successfully but don't appear in TestFlight or send notifications.

## Common Causes & Solutions

### 1. Export Compliance Not Answered
**Symptom**: Builds appear in App Store Connect but are not available to testers.

**Solution**:
1. Go to **App Store Connect** → **serveaso** → **TestFlight** → **iOS Builds**
2. Click on the latest build (e.g., 1.0.0 (324))
3. Look for a **yellow banner** saying "Missing Export Compliance"
4. Click **"Provide Export Compliance Information"**
5. Answer the questions:
   - **Does your app use encryption?** → Usually **NO** for most apps
   - If YES: Answer follow-up questions about encryption type
6. **Submit**

**To automate this**, add to `Info.plist`:
```xml
<key>ITSAppUsesNonExemptEncryption</key>
<false/>
```

---

### 2. TestFlight Group Not Enabled for New Builds
**Symptom**: Builds upload but don't auto-distribute to group.

**Solution**:
1. Go to **App Store Connect** → **serveaso** → **TestFlight**
2. Click **"Internal Testing"** (left sidebar)
3. Click **"Serveaso Team"** group
4. Check **"Enable automatic distribution"**
   - Toggle ON if it's OFF
   - This makes new builds automatically available to the group
5. **Save**

---

### 3. Testers Not Added to Group
**Symptom**: Builds available but you don't receive notifications.

**Solution**:
1. Go to **TestFlight** → **Internal Testing** → **Serveaso Team**
2. Under **"Testers"** section, check if your email is listed
3. If not, click **"+"** → Add your Apple ID email
4. Each tester must:
   - Install **TestFlight app** from App Store
   - Accept invitation email (check spam)
   - Open TestFlight → See "serveaso" app

---

### 4. Build Processing Stuck
**Symptom**: Build shows "Processing" for > 30 minutes.

**Solution**:
1. Go to **TestFlight** → **iOS Builds**
2. Check build status:
   - **Processing** → Wait (can take 5-30 min, rarely up to 2 hours)
   - **Ready to Test** → Should be available
   - **Missing Compliance** → Answer export compliance (see #1)
3. If stuck > 2 hours:
   - Contact Apple Support
   - Or upload a new build with incremented build number

---

### 5. API Key Permissions Insufficient
**Symptom**: Upload succeeds but distribution script fails silently.

**Solution**:
1. Go to **App Store Connect** → **Users and Access** → **Keys**
2. Find the key with ID matching `APPSTORE_API_KEY_ID` secret
3. Check **Access**: Must be **"App Manager"** or **"Admin"**
   - If **"Developer"** → Insufficient permissions, re-create key
4. If changed, update GitHub secret `APPSTORE_API_PRIVATE_KEY`

---

### 6. CI Script Failure Hidden by continue-on-error
**Symptom**: Workflow succeeds but TestFlight upload actually failed.

**Check GitHub Actions logs**:
1. Go to GitHub → **Actions** → Latest workflow run
2. Expand **"Upload to TestFlight"** step
3. Look for error messages:
   ```
   Cannot determine the Apple ID from Bundle ID
   API authentication failed
   Build not found
   ```

**Solution**: Fix the specific error shown in logs.

---

## How to Verify Build Distribution

### In App Store Connect:
1. **TestFlight** → **iOS Builds** → Click your build (1.0.0)
2. Check **"Test Details"** section:
   - **Groups**: Should show "Serveaso Team" with testers count
   - **Individual Testers**: Should list tester emails
3. **Status** should be **"Ready to Test"** (green checkmark)

### In TestFlight App (iPhone):
1. Open **TestFlight** app
2. Should see **"serveaso"** listed
3. Tap it → Should show latest build number
4. Tap **"Install"** or **"Update"**

### Email Notifications:
- Sent when **autoNotifyEnabled** is true for the build
- Can take 5-30 minutes after build becomes "Ready to Test"
- **Check spam folder**
- Subject: "serveaso 1.0.0 (Build 324) is now available to test"

---

## Automated Export Compliance Fix

To skip manual export compliance answers for every build, add this to your app's `Info.plist`:

**Location**: `apps/servease-ios/ios/Serveaso/Info.plist`

**Add before closing `</dict>` tag**:
```xml
<key>ITSAppUsesNonExemptEncryption</key>
<false/>
```

This tells Apple your app:
- Does not use encryption, OR
- Only uses exempt encryption (HTTPS, standard libraries)

**When to use `<false/>`**:
- ✅ App only uses HTTPS/TLS
- ✅ App uses standard iOS encryption (Keychain, CommonCrypto)
- ✅ No custom encryption implementation
- ✅ No VPN, authentication protocols, or proprietary encryption

**When to use `<true/>`**:
- ❌ Custom encryption algorithms
- ❌ VPN or secure tunneling
- ❌ End-to-end encryption for messaging
- ❌ Proprietary security protocols

After adding this, **future builds** will skip the export compliance prompt automatically.

---

## Quick Checklist

Before each build, ensure:
- [ ] API key has "App Manager" or "Admin" role
- [ ] TestFlight group "Serveaso Team" exists
- [ ] Automatic distribution enabled for the group
- [ ] At least one tester added to the group
- [ ] Tester has accepted invitation
- [ ] Export compliance answered (or automated via Info.plist)

After build uploads:
- [ ] Check GitHub Actions logs for errors
- [ ] Check App Store Connect TestFlight builds status
- [ ] Wait 5-30 min for processing
- [ ] Answer export compliance if prompted
- [ ] Check TestFlight app on iPhone
- [ ] Check email (and spam) for notification

---

## Still Not Working?

### Debug Steps:
1. **Check latest build status**:
   ```bash
   # In App Store Connect
   TestFlight → iOS Builds → 1.0.0 (latest build number)
   # Look at status and any warning banners
   ```

2. **Manually distribute a build**:
   - In App Store Connect, click the build
   - Under "Test Details" → "Groups"
   - Click "+" → Select "Serveaso Team"
   - This tests if the issue is with automation or App Store Connect setup

3. **Re-run GitHub Actions workflow**:
   - Go to GitHub → Actions → "Mobile Release Distribution"
   - Click "Run workflow" → Select "ios"
   - Watch the logs in real-time

4. **Test with a new build number**:
   - Sometimes Apple's processing gets stuck on a specific build
   - Trigger a new workflow run → This creates build 325, 326, etc.
   - Check if newer builds work

---

## Contact Support

If none of these work after 2 hours:
- **Apple Developer Support**: https://developer.apple.com/contact/
- Issue: "TestFlight build processing stuck" or "Build not appearing for testers"
- Provide: App ID (6779856137), Bundle ID (in.serveaseinnovation.serveaso), Build number

---

## Related Documentation
- [Apple TestFlight Guide](https://developer.apple.com/testflight/)
- [Export Compliance](https://developer.apple.com/documentation/security/complying_with_encryption_export_regulations)
- [App Store Connect API](https://developer.apple.com/documentation/appstoreconnectapi)
