Add-Type -AssemblyName System.Drawing

# Function to create image
function Create-Image {
    param (
        [string]$fileName,
        [int]$width,
        [int]$height,
        [string]$color
    )
    $bitmap = New-Object System.Drawing.Bitmap $width, $height
    $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
    $brush = switch ($color) {
        "red" { [System.Drawing.Brushes]::Red }
        "green" { [System.Drawing.Brushes]::Green }
        "blue" { [System.Drawing.Brushes]::Blue }
        "yellow" { [System.Drawing.Brushes]::Yellow }
    }
    $graphics.FillRectangle($brush, 0, 0, $width, $height)
    $bitmap.Save($fileName, [System.Drawing.Imaging.ImageFormat]::Png)
    $graphics.Dispose()
    $bitmap.Dispose()
}

# Create thumbnails (100x100)
Create-Image "red_thumb.png" 100 100 "red"
Create-Image "green_thumb.png" 100 100 "green"
Create-Image "blue_thumb.png" 100 100 "blue"
Create-Image "yellow_thumb.png" 100 100 "yellow"

# Create slideshow images (500x300)
Create-Image "red_slide.png" 500 300 "red"
Create-Image "green_slide.png" 500 300 "green"
Create-Image "blue_slide.png" 500 300 "blue"
Create-Image "yellow_slide.png" 500 300 "yellow"