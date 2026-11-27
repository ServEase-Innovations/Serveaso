#!/bin/bash
# Convert screenshots for App Store submission
# Removes alpha channel and adds white background
# Apple requires RGB color space (no alpha) for App Store screenshots

set -e

# Check if ImageMagick is installed
if ! command -v magick &> /dev/null && ! command -v convert &> /dev/null; then
    echo "❌ ImageMagick is not installed."
    echo ""
    echo "Install with Homebrew:"
    echo "  brew install imagemagick"
    echo ""
    echo "Or download from: https://imagemagick.org/script/download.php"
    exit 1
fi

# Function to convert a single image
convert_image() {
    local input_file="$1"
    local output_file="$2"
    
    echo "Converting: $(basename "$input_file")"
    
    # Use magick if available (ImageMagick 7), otherwise use convert (ImageMagick 6)
    if command -v magick &> /dev/null; then
        magick "$input_file" \
            -background white \
            -alpha remove \
            -alpha off \
            -colorspace sRGB \
            -quality 100 \
            "$output_file"
    else
        convert "$input_file" \
            -background white \
            -alpha remove \
            -alpha off \
            -colorspace sRGB \
            -quality 100 \
            "$output_file"
    fi
    
    echo "  ✓ Saved: $(basename "$output_file")"
}

# Check if input directory is provided
if [ $# -eq 0 ]; then
    echo "Usage: $0 <input_directory> [output_directory]"
    echo ""
    echo "Example:"
    echo "  $0 ~/Desktop/screenshots"
    echo "  $0 ~/Desktop/screenshots ~/Desktop/appstore-ready"
    exit 1
fi

INPUT_DIR="$1"
OUTPUT_DIR="${2:-${INPUT_DIR}/appstore-ready}"

# Check if input directory exists
if [ ! -d "$INPUT_DIR" ]; then
    echo "❌ Input directory does not exist: $INPUT_DIR"
    exit 1
fi

# Create output directory
mkdir -p "$OUTPUT_DIR"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🖼️  App Store Screenshot Converter"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Input:  $INPUT_DIR"
echo "Output: $OUTPUT_DIR"
echo ""

# Counter for processed files
count=0

# Process all PNG files
for file in "$INPUT_DIR"/*.png; do
    if [ -f "$file" ]; then
        filename=$(basename "$file" .png)
        output_file="$OUTPUT_DIR/${filename}.png"
        convert_image "$file" "$output_file"
        ((count++))
    fi
done

# Process all JPG/JPEG files
for file in "$INPUT_DIR"/*.jpg "$INPUT_DIR"/*.jpeg; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")
        filename="${filename%.*}"
        output_file="$OUTPUT_DIR/${filename}.jpg"
        convert_image "$file" "$output_file"
        ((count++))
    fi
done

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Conversion complete!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Processed: $count image(s)"
echo "Saved to:  $OUTPUT_DIR"
echo ""
echo "Next steps:"
echo "1. Review images in: $OUTPUT_DIR"
echo "2. Upload to App Store Connect → App Information → App Previews and Screenshots"
echo ""
echo "Required sizes for iPhone:"
echo "  • 6.9\" Display (iPhone 16 Pro Max): 1320 x 2868 px"
echo "  • 6.7\" Display (iPhone 15 Plus):    1290 x 2796 px"
echo "  • 6.5\" Display (iPhone 11 Pro Max): 1242 x 2688 px"
echo "  • 6.1\" Display (iPhone 15):         1179 x 2556 px"
echo "  • 5.5\" Display (iPhone 8 Plus):     1242 x 2208 px"
echo ""
