# App Store Screenshot Preparation Guide

## Overview
This guide helps you prepare your app screenshots for App Store submission according to Apple's [Asset Best Practices](https://developer.apple.com/app-store/asset-best-practices/).

## Your Screenshots

You have 5 excellent screenshots showing:
1. **My Wallet** - Transaction history and balance
2. **My Account** - User profile and verification
3. **Settings** - Language selection (multi-language support!)
4. **My Bookings** - Booking management
5. **Home** - Main service selection screen

## Technical Requirements

### Apple's Requirements:
✅ **Color Space**: RGB (no alpha channel)
✅ **Format**: PNG or JPEG
✅ **Quality**: High resolution, no compression artifacts
✅ **Dimensions**: Match device screen size exactly

### Common Issues:
❌ **Alpha channel** - Your images have transparency (gray background)
❌ Need to remove alpha and add solid background

---

## Step 1: Install ImageMagick (if not installed)

ImageMagick is a free tool for image processing.

### On Mac:
```bash
brew install imagemagick
```

### Verify installation:
```bash
magick -version
```

---

## Step 2: Save Your Screenshots

1. **Save the 5 images** you shared to a folder on your Desktop:
   ```
   ~/Desktop/servease-screenshots/
   ```

2. **Name them clearly**:
   - `01-home.png`
   - `02-bookings.png`
   - `03-wallet.png`
   - `04-account.png`
   - `05-settings.png`

---

## Step 3: Convert Images

Run the conversion script:

```bash
cd /Users/ronit/Desktop/serveaso/Serveaso-BE
chmod +x convert-appstore-screenshots.sh
./convert-appstore-screenshots.sh ~/Desktop/servease-screenshots
```

This will:
- Remove alpha channel
- Add white background
- Convert to RGB color space
- Save to `~/Desktop/servease-screenshots/appstore-ready/`

---

## Step 4: Check Image Dimensions

Your screenshots appear to be iPhone mockups. Check their dimensions:

```bash
cd ~/Desktop/servease-screenshots/appstore-ready
sips -g pixelWidth -g pixelHeight *.png
```

### Required Dimensions by Device:

| Device | Display Size | Required Resolution | Aspect Ratio |
|--------|--------------|---------------------|--------------|
| iPhone 16 Pro Max | 6.9" | 1320 × 2868 px | 19.5:9 |
| iPhone 15 Pro Max | 6.7" | 1290 × 2796 px | 19.5:9 |
| iPhone 15 Plus | 6.7" | 1290 × 2796 px | 19.5:9 |
| iPhone 14 Pro Max | 6.7" | 1290 × 2796 px | 19.5:9 |
| iPhone 11 Pro Max | 6.5" | 1242 × 2688 px | 19.5:9 |
| iPhone 15 | 6.1" | 1179 × 2556 px | 19.5:9 |
| iPhone 8 Plus | 5.5" | 1242 × 2208 px | 16:9 |

**Note**: You must provide screenshots for at least ONE device size. Apple can auto-scale to other sizes.

---

## Step 5: Resize if Needed

If your screenshots are not the right size, resize them:

### For 6.7" Display (iPhone 15 Pro Max) - Recommended:
```bash
cd ~/Desktop/servease-screenshots/appstore-ready
for file in *.png; do
  magick "$file" -resize 1290x2796 -background white -gravity center -extent 1290x2796 "resized-$file"
done
```

### For 6.5" Display (iPhone 11 Pro Max):
```bash
for file in *.png; do
  magick "$file" -resize 1242x2688 -background white -gravity center -extent 1242x2688 "resized-$file"
done
```

---

## Step 6: Remove Device Frame (Optional but Recommended)

Your screenshots include the iPhone device frame. Apple recommends:
- ✅ **Screen-only screenshots** (no device frame) - Looks cleaner in App Store
- ⚠️ **Device mockups** (with frame) - Acceptable but takes more space

### To crop out just the screen:

If your images are mockups with frames, you need to crop to just the screen content. The exact crop depends on your mockup dimensions.

**Manual approach (easiest)**:
1. Open each image in **Preview** (Mac)
2. Use **Tools → Rectangular Selection**
3. Select just the phone screen (excluding frame)
4. **Crop** (Cmd+K)
5. **Save**

**Automated approach** (if all mockups are identical):
```bash
# Example: Crop 100px from each side
magick input.png -crop 1090x2576+100+146 +repage output.png
```

Adjust the crop values based on your mockup's frame size.

---

## Step 7: Optimize Image Size

Apple recommends keeping file sizes under 500KB per screenshot for faster loading.

```bash
cd ~/Desktop/servease-screenshots/appstore-ready

# Optimize PNGs (lossy compression)
for file in *.png; do
  magick "$file" -quality 85 -define png:compression-level=9 "optimized-$file"
done

# Or convert to JPEG (smaller file size)
for file in *.png; do
  magick "$file" -quality 90 "${file%.png}.jpg"
done
```

---

## Step 8: Verify Final Images

Check that your images meet all requirements:

```bash
cd ~/Desktop/servease-screenshots/appstore-ready

# Check dimensions
sips -g pixelWidth -g pixelHeight *.png

# Check file sizes
ls -lh *.png

# Check color space (should be RGB, not RGBA)
sips -g space *.png
```

✅ **Should show**: `space: RGB` (not RGBA)
✅ **File size**: < 500KB each
✅ **Dimensions**: Match one of Apple's required sizes

---

## Step 9: Upload to App Store Connect

1. Go to **App Store Connect** → https://appstoreconnect.apple.com
2. Click **"serveaso"** app
3. Click **"1.0 Prepare for Submission"** (or current version)
4. Scroll to **"App Previews and Screenshots"**
5. Select device size (e.g., **6.7" Display**)
6. Click **"+"** to add screenshots
7. **Drag and drop** your images in order:
   - 01-home.png (main screen first!)
   - 02-bookings.png
   - 03-wallet.png
   - 04-account.png
   - 05-settings.png
8. **Click "Save"**

### Screenshot Order Best Practices:
1. **Home/Main screen** - Shows what the app does
2. **Key feature 1** - Bookings (core functionality)
3. **Key feature 2** - Wallet (value proposition)
4. **Key feature 3** - Account (trust/verification)
5. **Additional feature** - Settings (accessibility/i18n)

---

## Alternative: Use Actual iPhone Screenshots

For the best quality, take screenshots directly from TestFlight:

### On iPhone:
1. Install app from TestFlight
2. Navigate to each screen
3. Press **Volume Up + Side Button** (iPhone X and later)
4. Screenshots save to Photos app
5. **AirDrop** to Mac
6. Run the conversion script

### Benefits:
- ✅ Exact device resolution
- ✅ No device frame to remove
- ✅ Authentic UI (not mockup)
- ✅ Faster processing

---

## Screenshot Content Best Practices

### Do:
✅ Show real content (not "Lorem Ipsum")
✅ Use realistic but generic data (no real customer info)
✅ Set time to 9:41 AM (Apple's standard)
✅ Full cellular signal and WiFi
✅ Fully charged battery (or hide status bar)
✅ Show your app's unique value
✅ Include localized screenshots for each language

### Don't:
❌ No personal information (real names, emails, addresses)
❌ No low battery indicator
❌ No notifications visible
❌ No poor cellular signal
❌ No placeholder content ("Test", "Example")
❌ No competitor names or logos
❌ No inappropriate content

---

## Multi-Language Screenshots

Since your app supports Hindi, Bengali, and Kannada, you should provide localized screenshots:

1. In **App Store Connect** → **App Information**
2. Add localizations for:
   - Hindi (हिन्दी)
   - Bengali (বাংলা)
   - Kannada (ಕನ್ನಡ)
3. Take screenshots with app set to each language
4. Upload language-specific screenshots for each localization

**Tip**: Only localize the key screens (Home, Bookings). Apple allows some English screenshots if the UI is mostly icons/visual.

---

## Quick Reference Commands

### Full conversion pipeline:
```bash
# 1. Install ImageMagick
brew install imagemagick

# 2. Convert images (remove alpha)
cd /Users/ronit/Desktop/serveaso/Serveaso-BE
./convert-appstore-screenshots.sh ~/Desktop/servease-screenshots

# 3. Check dimensions
cd ~/Desktop/servease-screenshots/appstore-ready
sips -g pixelWidth -g pixelHeight *.png

# 4. Resize if needed (for 6.7" display)
for file in *.png; do
  magick "$file" -resize 1290x2796 -background white -gravity center -extent 1290x2796 "final-$file"
done

# 5. Verify no alpha channel
sips -g space final-*.png
```

---

## Troubleshooting

### "magick: command not found"
Install ImageMagick:
```bash
brew install imagemagick
```

### Screenshots rejected: "Invalid color space"
Your images still have alpha. Re-run conversion:
```bash
magick input.png -background white -alpha remove -alpha off -colorspace sRGB output.png
```

### Screenshots rejected: "Invalid dimensions"
Check required size for your selected device:
```bash
sips -g pixelWidth -g pixelHeight yourimage.png
```

Resize to match Apple's requirements (see Step 5).

### File size too large
Compress further:
```bash
magick input.png -quality 80 -strip output.png
```

### Gray background visible
Your conversion didn't apply white background. Use:
```bash
magick input.png -background white -flatten output.png
```

---

## Summary

1. ✅ **Save your 5 screenshots** to a folder
2. ✅ **Run conversion script** to remove alpha channel
3. ✅ **Check dimensions** match Apple's requirements
4. ✅ **Resize if needed** to match device size
5. ✅ **Remove device frame** (optional but recommended)
6. ✅ **Verify no alpha** (should be RGB, not RGBA)
7. ✅ **Upload to App Store Connect** in order
8. ✅ **Add localized versions** for Hindi, Bengali, Kannada

---

## Need Help?

If you encounter issues:
1. Share the error message from App Store Connect
2. Check image properties: `sips -g all yourimage.png`
3. Verify color space: `sips -g space yourimage.png`
4. Check file size: `ls -lh yourimage.png`

Good luck with your App Store submission! 🚀
