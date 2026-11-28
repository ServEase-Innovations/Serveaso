#!/bin/bash
# Generate all iOS app icon sizes from a single 1024x1024 source image
set -e

if [ $# -eq 0 ]; then
    echo "Usage: $0 <input-icon.png>"
    echo ""
    echo "Input requirements:"
    echo "  • 1024×1024 pixels (exactly)"
    echo "  • PNG format"
    echo "  • No transparency (solid background)"
    echo "  • RGB color space"
    echo ""
    echo "Example:"
    echo "  $0 ~/Downloads/new-app-icon.png"
    exit 1
fi

INPUT_ICON="$1"
PROJECT_DIR="/Users/ronit/Desktop/serveaso/Serveaso-BE/apps/servease-ios"
ICON_DIR="${PROJECT_DIR}/ios/Serveaso/Images.xcassets/AppIcon.appiconset"

# Check if ImageMagick is installed
if ! command -v magick &> /dev/null; then
    echo "❌ ImageMagick is not installed."
    echo ""
    echo "Install with:"
    echo "  brew install imagemagick"
    exit 1
fi

# Check if input file exists
if [ ! -f "$INPUT_ICON" ]; then
    echo "❌ Input file not found: $INPUT_ICON"
    exit 1
fi

# Check dimensions
DIMENSIONS=$(sips -g pixelWidth -g pixelHeight "$INPUT_ICON" | grep -E "pixelWidth|pixelHeight" | awk '{print $2}')
WIDTH=$(echo "$DIMENSIONS" | head -1)
HEIGHT=$(echo "$DIMENSIONS" | tail -1)

if [ "$WIDTH" != "1024" ] || [ "$HEIGHT" != "1024" ]; then
    echo "❌ Icon must be exactly 1024×1024 pixels"
    echo "   Current size: ${WIDTH}×${HEIGHT}"
    echo ""
    echo "Resize with:"
    echo "  magick $INPUT_ICON -resize 1024x1024! resized-icon.png"
    exit 1
fi

# Check for alpha channel
HAS_ALPHA=$(sips -g hasAlpha "$INPUT_ICON" | grep "hasAlpha" | awk '{print $2}')
if [ "$HAS_ALPHA" == "yes" ]; then
    echo "⚠️  Warning: Icon has transparency (alpha channel)"
    echo "   iOS requires icons without transparency"
    echo ""
    echo "Removing alpha channel..."
    magick "$INPUT_ICON" -background white -alpha remove -alpha off "/tmp/icon-no-alpha.png"
    INPUT_ICON="/tmp/icon-no-alpha.png"
    echo "✓ Alpha channel removed"
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📱 iOS App Icon Generator"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Source: $INPUT_ICON"
echo "Output: $ICON_DIR"
echo ""

# Create backup
BACKUP_DIR="${ICON_DIR}.backup-$(date +%Y%m%d-%H%M%S)"
echo "Creating backup: $(basename $BACKUP_DIR)"
cp -r "$ICON_DIR" "$BACKUP_DIR"

# Generate all required sizes
declare -A SIZES=(
    # App Store
    ["ios-marketing-1024x1024-1x.png"]="1024"
    
    # iPhone
    ["iphone-60x60-3x.png"]="180"
    ["iphone-60x60-2x.png"]="120"
    ["iphone-40x40-3x.png"]="120"
    ["iphone-40x40-2x.png"]="80"
    ["iphone-29x29-3x.png"]="87"
    ["iphone-29x29-2x.png"]="58"
    ["iphone-29x29-1x.png"]="29"
    ["iphone-20x20-3x.png"]="60"
    ["iphone-20x20-2x.png"]="40"
    
    # Legacy
    ["Icon-1024.png"]="1024"
    ["Icon-180.png"]="180"
    ["Icon-120.png"]="120"
    ["Icon-87.png"]="87"
    ["Icon-80.png"]="80"
    ["Icon-60.png"]="60"
    ["Icon-58.png"]="58"
    ["Icon-40.png"]="40"
    
    # iPad
    ["ipad-83.5x83.5-2x.png"]="167"
    ["ipad-76x76-2x.png"]="152"
    ["ipad-76x76-1x.png"]="76"
    ["ipad-72x72-2x.png"]="144"
    ["ipad-72x72-1x.png"]="72"
    ["ipad-50x50-2x.png"]="100"
    ["ipad-50x50-1x.png"]="50"
    ["ipad-40x40-2x.png"]="80"
    ["ipad-40x40-1x.png"]="40"
    ["ipad-29x29-2x.png"]="58"
    ["ipad-29x29-1x.png"]="29"
    ["ipad-20x20-2x.png"]="40"
    ["ipad-20x20-1x.png"]="20"
    
    # iPhone legacy
    ["iphone-57x57-2x.png"]="114"
    ["iphone-57x57-1x.png"]="57"
)

echo "Generating icon sizes..."
count=0
for filename in "${!SIZES[@]}"; do
    size="${SIZES[$filename]}"
    output_path="${ICON_DIR}/${filename}"
    
    magick "$INPUT_ICON" \
        -resize "${size}x${size}" \
        -quality 100 \
        "$output_path"
    
    ((count++))
    if [ $((count % 5)) -eq 0 ]; then
        echo "  Generated $count/${#SIZES[@]} sizes..."
    fi
done

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Icon generation complete!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Generated: $count icon files"
echo "Location: $ICON_DIR"
echo "Backup: $BACKUP_DIR"
echo ""
echo "Next steps:"
echo "1. Review icons: open $ICON_DIR"
echo "2. Commit changes:"
echo "   cd $PROJECT_DIR"
echo "   git add ios/Serveaso/Images.xcassets/AppIcon.appiconset/"
echo "   git commit -m \"Update iOS app icon\""
echo "   git push"
echo "3. Trigger GitHub Actions to build new version"
echo "4. New icon will appear in TestFlight and App Store"
echo ""
