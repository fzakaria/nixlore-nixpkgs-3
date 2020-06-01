From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilda: 1.5.1 -> 1.5.2
Date: Mon, 01 Jun 2020 17:10:33 +0000
Message-ID: <89046.c636992514@nixpkgs.nixlore.dev>
In-Reply-To: <89046@nixpkgs.nixlore.dev>
References: <89046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89046#issuecomment-636992514
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed to launch on Ubuntu 18.04 using ``nixpkgs-review 89046``; ``tilda``:

```bash
[nix-shell:~/.cache/nixpkgs-review/pr-89046]$ tilda

(process:23503): tilda-WARNING **: 13:08:41.107: Could not setup locale.

(process:23503): Gtk-WARNING **: 13:08:41.108: Locale not supported by C library.
        Using the fallback 'C' locale.
Creating directory:'/home/.../.config/tilda'
Gtk-Message: 13:08:41.131: Failed to load module "canberra-gtk-module"
Gtk-Message: 13:08:41.132: Failed to load module "canberra-gtk-module"
Tilda encountered an error: Success
Unable to set tilda's icon: /nix/store/fy3n6lxyb9x4mny97bcgkcqljmi2x4fi-tilda-1.5.2/share/pixmaps/tilda.png
Starting the wizard to configure tilda options.

(tilda:23503): Gtk-WARNING **: 13:08:41.210: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /usr/share/icons/gnome/16x16/status/image-missing.png: Unable to load image-loading module: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: cannot open shared object file: No such file or directory (gdk-pixbuf-error-quark, 5)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /usr/share/icons/gnome/16x16/status/image-missing.png: Unable to load image-loading module: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: /snap/code/31/usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so: cannot open shared object file: No such file or directory (gdk-pixbuf-error-quark, 5)

(tilda:23503): Gtk-CRITICAL **: 13:08:41.247: gtk_main_quit: assertion 'main_loops != NULL' failed
Aborted (core dumped)
```
