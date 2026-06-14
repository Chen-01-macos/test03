Add-Type -AssemblyName System.Drawing

$baseDir = Join-Path $PSScriptRoot "icons"
if (-not (Test-Path $baseDir)) { New-Item -ItemType Directory -Path $baseDir -Force | Out-Null }

function global:Make-Icon($Size, $FilePath) {
    $bmp = New-Object System.Drawing.Bitmap $Size, $Size
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

    $rect = New-Object System.Drawing.Rectangle 0, 0, $Size, $Size
    $c1 = [System.Drawing.Color]::FromArgb(255, 26, 0, 51)
    $c2 = [System.Drawing.Color]::FromArgb(255, 42, 10, 74)
    $bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush $rect, $c1, $c2, [System.Drawing.Drawing2D.LinearGradientMode]::ForwardDiagonal
    $pad = [int]($Size * 0.08)
    $g.FillEllipse($bgBrush, $pad, $pad, [int]($Size * 0.84), [int]($Size * 0.84))

    $penColor = [System.Drawing.Color]::FromArgb(220, 150, 80, 255)
    $pen = New-Object System.Drawing.Pen $penColor, [int]($Size * 0.025)
    $g.DrawEllipse($pen, [int]($Size * 0.1), [int]($Size * 0.1), [int]($Size * 0.8), [int]($Size * 0.8))

    $sc = [System.Drawing.Color]::FromArgb(255, 255, 200, 80)
    $sb = New-Object System.Drawing.SolidBrush $sc
    $cx = [float]($Size / 2.0)
    $cy = [float]($Size / 2.0)
    $ss = [float]($Size * 0.09)

    $pts = @(
        (New-Object System.Drawing.PointF ($cx, ($cy - $ss * 1.8))),
        (New-Object System.Drawing.PointF (($cx + $ss * 0.5), ($cy - $ss * 0.5))),
        (New-Object System.Drawing.PointF (($cx + $ss * 1.8), $cy)),
        (New-Object System.Drawing.PointF (($cx + $ss * 0.5), ($cy + $ss * 0.5))),
        (New-Object System.Drawing.PointF ($cx, ($cy + $ss * 1.8))),
        (New-Object System.Drawing.PointF (($cx - $ss * 0.5), ($cy + $ss * 0.5))),
        (New-Object System.Drawing.PointF (($cx - $ss * 1.8), $cy)),
        (New-Object System.Drawing.PointF (($cx - $ss * 0.5), ($cy - $ss * 0.5)))
    )
    $g.FillPolygon($sb, $pts)

    $wc = [System.Drawing.Color]::FromArgb(255, 200, 150, 255)
    $wpen = New-Object System.Drawing.Pen $wc, [int]([Math]::Max(2, $Size * 0.03))
    $s = [float]($Size * 0.18)
    $g.DrawLine($wpen, [float]($Size * 0.22 - $s), [float]($cy - $s * 0.6), [float]($Size * 0.22 + $s), [float]($cy + $s * 0.6))
    $g.DrawLine($wpen, [float]($Size * 0.22 - $s * 0.5), [float]($cy - $s * 0.3), [float]($Size * 0.22 + $s * 0.5), [float]($cy + $s * 0.3))
    $g.DrawLine($wpen, [float]($Size * 0.78 - $s), [float]($cy - $s * 0.6), [float]($Size * 0.78 + $s), [float]($cy + $s * 0.6))
    $g.DrawLine($wpen, [float]($Size * 0.78 - $s * 0.5), [float]($cy - $s * 0.3), [float]($Size * 0.78 + $s * 0.5), [float]($cy + $s * 0.3))

    $tc = [System.Drawing.Color]::FromArgb(255, 255, 220, 136)
    $tb = New-Object System.Drawing.SolidBrush $tc
    $tf = New-Object System.Drawing.Font("Microsoft YaHei", [int]($Size * 0.13), [System.Drawing.FontStyle]::Bold)
    $sf = New-Object System.Drawing.StringFormat
    $sf.Alignment = [System.Drawing.StringAlignment]::Center
    $sf.LineAlignment = [System.Drawing.StringAlignment]::Center
    $tr = New-Object System.Drawing.RectangleF 0, [int]($Size * 0.68), $Size, [int]($Size * 0.3)
    $g.DrawString("暗", $tf, $tb, $tr, $sf)

    $g.Dispose()
    $bmp.Save($FilePath, [System.Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
}

Make-Icon 192 (Join-Path $baseDir "icon-192.png")
Make-Icon 512 (Join-Path $baseDir "icon-512.png")
Write-Host "Done"
