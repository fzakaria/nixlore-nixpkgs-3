From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?ristretto_misbehaves_=E2=80=93_no_image_display,_can't_browse_i?= =?utf-8?q?mages?=
Date: Sun, 15 Jun 2014 06:29:25 +0000
Message-ID: <2946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2946
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently I noticed my `ristretto` is broken:

```
[shana@lenalee:~]$ ristretto

(ristretto:22856): Gtk-WARNING **: Could not find the icon 'ristretto'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
    http://icon-theme.freedesktop.org/releases

(ristretto:22856): GdkPixbuf-CRITICAL **: gdk_pixbuf_saturate_and_pixelate: assertion 'GDK_IS_PIXBUF (src)' failed
```

If I try to browse through files, it does not recognise any file as an image (doesn't show in file browser). If I try to open an image directly through CLI, it does not display.

I'm unsure what could have caused this breakage although the last time I remember it working was when I ran KDE alongside it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2946
