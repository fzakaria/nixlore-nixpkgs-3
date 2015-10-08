From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redshift-gtk
Date: Thu, 08 Oct 2015 09:27:24 +0000
Message-ID: <10280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10280
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ redshift-gtk
ERROR:root:Could not find any typelib for Gtk
Traceback (most recent call last):
  File "/nix/store/zinn3vapx188l4mx4m6q79barxwqa371-redshift-1.10/bin/.redshift-gtk-wrapped", line 26, in <module>
    from redshift_gtk.statusicon import run
  File "/nix/store/zinn3vapx188l4mx4m6q79barxwqa371-redshift-1.10/lib/python3.4/site-packages/redshift_gtk/statusicon.py", line 32, in <module>
    from gi.repository import Gtk, GLib, GObject
ImportError: cannot import name 'Gtk'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10280
