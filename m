From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: 1.1.4 -> 1.2.0
Date: Sun, 14 Jul 2019 18:22:13 +0000
Message-ID: <64730.r261593613@nixpkgs.nixlore.dev>
In-Reply-To: <64730@nixpkgs.nixlore.dev>
References: <64730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64730#pullrequestreview-261593613
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while trying to use one of the binaries, i got this error:
```
./results/syncthing-gtk/bin/syncthing-gtk
Traceback (most recent call last):
  File "/nix/store/fgqzbqacdxi5jy1dy84adffvjn65br3x-syncthing-gtk-0.9.4/bin/..syncthing-gtk-wrapped-wrapped", line 38, in <module>
    from syncthing_gtk.app import App
  File "/nix/store/fgqzbqacdxi5jy1dy84adffvjn65br3x-syncthing-gtk-0.9.4/lib/python2.7/site-packages/syncthing_gtk/app.py", line 9, in <module>
    from gi.repository import Gtk, Gio, Gdk, GLib, GdkPixbuf
  File "/nix/store/kikf0730sv6d1wyzhmq6f1ihv3nfrh7c-python2.7-pygobject-3.32.1/lib/python2.7/site-packages/gi/importer.py", line 140, in load_module
    raise ImportError(e)
ImportError: Typelib file for namespace 'Pango', version '1.0' not found
```
