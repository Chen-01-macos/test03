using System;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.IO;

class MakeIcon {
    static void Main(string[] args) {
        string dir = args.Length > 0 ? args[0] : "icons";
        Directory.CreateDirectory(dir);
        MakeIcon(dir + "/icon-192.png", 192);
        MakeIcon(dir + "/icon-512.png", 512);
        Console.WriteLine("Done");
    }

    static void MakeIcon(string path, int sz) {
        using var bmp = new Bitmap(sz, sz);
        using var g = Graphics.FromImage(bmp);
        g.SmoothingMode = SmoothingMode.HighQuality;
        g.InterpolationMode = InterpolationMode.HighQualityBicubic;

        var rect = new Rectangle(0, 0, sz, sz);
        using var bg = new LinearGradientBrush(rect,
            Color.FromArgb(255, 26, 0, 51),
            Color.FromArgb(255, 42, 10, 74),
            LinearGradientMode.ForwardDiagonal);
        int pad = (int)(sz * 0.08);
        g.FillEllipse(bg, pad, pad, (int)(sz * 0.84), (int)(sz * 0.84));

        using var pen = new Pen(Color.FromArgb(220, 150, 80, 255), sz * 0.025f);
        g.DrawEllipse(pen, (int)(sz * 0.1), (int)(sz * 0.1), (int)(sz * 0.8), (int)(sz * 0.8));

        float cx = sz / 2f, cy = sz / 2f, ss = sz * 0.09f;
        using var sb = new SolidBrush(Color.FromArgb(255, 255, 200, 80));
        var pts = new PointF[] {
            new PointF(cx, cy - ss * 1.8f),
            new PointF(cx + ss * 0.5f, cy - ss * 0.5f),
            new PointF(cx + ss * 1.8f, cy),
            new PointF(cx + ss * 0.5f, cy + ss * 0.5f),
            new PointF(cx, cy + ss * 1.8f),
            new PointF(cx - ss * 0.5f, cy + ss * 0.5f),
            new PointF(cx - ss * 1.8f, cy),
            new PointF(cx - ss * 0.5f, cy - ss * 0.5f),
        };
        g.FillPolygon(sb, pts);

        using var wpen = new Pen(Color.FromArgb(255, 200, 150, 255), Math.Max(2, sz * 0.03f));
        float s = sz * 0.18f;
        float lx1 = sz * 0.22f, lx2 = sz * 0.78f;
        g.DrawLine(wpen, lx1 - s, cy - s * 0.6f, lx1 + s, cy + s * 0.6f);
        g.DrawLine(wpen, lx1 - s * 0.5f, cy - s * 0.3f, lx1 + s * 0.5f, cy + s * 0.3f);
        g.DrawLine(wpen, lx2 - s, cy - s * 0.6f, lx2 + s, cy + s * 0.6f);
        g.DrawLine(wpen, lx2 - s * 0.5f, cy - s * 0.3f, lx2 + s * 0.5f, cy + s * 0.3f);

        using var font = new Font("Microsoft YaHei", sz * 0.13f, FontStyle.Bold);
        using var tb = new SolidBrush(Color.FromArgb(255, 255, 220, 136));
        var sf = new StringFormat { Alignment = StringAlignment.Center, LineAlignment = StringAlignment.Center };
        g.DrawString("暗", font, tb, new RectangleF(0, sz * 0.68f, sz, sz * 0.3f), sf);

        bmp.Save(path, ImageFormat.Png);
        Console.WriteLine("Created: " + path);
    }
}
