Add-Type -AssemblyName System.Drawing

$workDir = "$env:TEMP\dotnet-icon-gen"
New-Item -ItemType Directory -Path $workDir -Force | Out-Null
$iconDir = Join-Path $workDir "icons"
New-Item -ItemType Directory -Path $iconDir -Force | Out-Null

function global:Draw-GameIcon($Size, $OutPath) {
    $bmp = New-Object System.Drawing.Bitmap $Size, $Size
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

    # Background circle - dark purple
    $bgBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 26, 0, 51))
    $pad = [int]($Size * 0.08)
    $bSize = [int]($Size * 0.84)
    $g.FillEllipse($bgBrush, $pad, $pad, $bSize, $bSize)

    # Glow border ring
    $borderPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(220, 150, 80, 255), [int]($Size * 0.025))
    $g.DrawEllipse($borderPen, [int]($Size * 0.1), [int]($Size * 0.1), [int]($Size * 0.8), [int]($Size * 0.8))

    # Star in center - gold
    $cx = [float]($Size / 2.0)
    $cy = [float]($Size / 2.0)
    $ss = [float]($Size * 0.09)
    $sc = [System.Drawing.Color]::FromArgb(255, 255, 200, 80)
    $starBrush = New-Object System.Drawing.SolidBrush $sc

    # Draw star as polygon (8 points)
    $pts = @(
        (New-Object System.Drawing.PointF($cx, [float]($cy - $ss * 1.8))),
        (New-Object System.Drawing.PointF([float]($cx + $ss * 0.5), [float]($cy - $ss * 0.5))),
        (New-Object System.Drawing.PointF([float]($cx + $ss * 1.8), $cy)),
        (New-Object System.Drawing.PointF([float]($cx + $ss * 0.5), [float]($cy + $ss * 0.5))),
        (New-Object System.Drawing.PointF($cx, [float]($cy + $ss * 1.8))),
        (New-Object System.Drawing.PointF([float]($cx - $ss * 0.5), [float]($cy + $ss * 0.5))),
        (New-Object System.Drawing.PointF([float]($cx - $ss * 1.8), $cy)),
        (New-Object System.Drawing.PointF([float]($cx - $ss * 0.5), [float]($cy - $ss * 0.5)))
    )
    $g.FillPolygon($starBrush, $pts)

    # Cross swords - purple
    $wc = [System.Drawing.Color]::FromArgb(255, 200, 150, 255)
    $wpenWidth = [Math]::Max(2, [int]($Size * 0.03))
    $wpen = New-Object System.Drawing.Pen $wc, $wpenWidth
    $s = [float]($Size * 0.18)
    $lx1 = [float]($Size * 0.22)
    $lx2 = [float]($Size * 0.78)
    # left X
    $g.DrawLine($wpen, [float]($lx1 - $s), [float]($cy - $s * 0.6), [float]($lx1 + $s), [float]($cy + $s * 0.6))
    $g.DrawLine($wpen, [float]($lx1 - $s), [float]($cy + $s * 0.6), [float]($lx1 + $s), [float]($cy - $s * 0.6))
    # right X
    $g.DrawLine($wpen, [float]($lx2 - $s), [float]($cy - $s * 0.6), [float]($lx2 + $s), [float]($cy + $s * 0.6))
    $g.DrawLine($wpen, [float]($lx2 - $s), [float]($cy + $s * 0.6), [float]($lx2 + $s), [float]($cy - $s * 0.6))

    # Draw Chinese character "A" (for "AnYe" / Dark Night)
    try {
        $fs = [int]($Size * 0.13)
        if ($fs -lt 6) { $fs = 6 }
        $font = New-Object System.Drawing.Font("Microsoft YaHei", $fs, [System.Drawing.FontStyle]::Bold)
        $tc = [System.Drawing.Color]::FromArgb(255, 255, 220, 136)
        $textBrush = New-Object System.Drawing.SolidBrush $tc
        $sf = New-Object System.Drawing.StringFormat
        $sf.Alignment = [System.Drawing.StringAlignment]::Center
        $sf.LineAlignment = [System.Drawing.StringAlignment]::Center
        $rectObj = New-Object System.Drawing.RectangleF 0, [int]($Size * 0.68), $Size, [int]($Size * 0.3)
        $g.DrawString([char]0x6697, $font, $textBrush, $rectObj, $sf)
    } catch {
        Write-Host "Font unavailable, text skipped"
    }

    $g.Dispose()
    $bmp.Save($OutPath, [System.Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
    Write-Host "Created: $OutPath"
}

Draw-GameIcon 192 (Join-Path $iconDir "icon-192.png")
Draw-GameIcon 512 (Join-Path $iconDir "icon-512.png")

$targetDir = Join-Path $PSScriptRoot "icons"
New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
Copy-Item (Join-Path $iconDir "*.png") $targetDir -Force
Write-Host "All icons generated successfully!"
