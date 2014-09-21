From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Roxterm
Date: Sun, 21 Sep 2014 13:11:52 +0000
Message-ID: <4191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4191
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapped the GDK_PIXBUF_MODULE_FILE environment variable so that roxterm is able to
load svg files.

Without it I would get the following warnings when starting roxterm:

```
Gtk-WARNING **: Error loading icon from file '/nix/store/36haql12nc3c91jqf0w8nz29zrwxd2gl-roxterm-2.9.4/share/icons/hicolor/scalable/apps/roxterm.svg':
Couldn't recognize the image file format for file '/nix/store/36haql12nc3c91jqf0w8nz29zrwxd2gl-roxterm-2.9.4/share/icons/hicolor/scalable/apps/roxterm.svg'
```

Also added myself as the maintainer for roxterm.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4191
base-commit: 3675926e19f8005e7c513aa30b6c62bd209f45ba
