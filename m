From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pasystray doesn't seem to start in KDE5 in 15.09
Date: Wed, 02 Mar 2016 04:54:41 +0000
Message-ID: <13609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13609
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posted a similar here too: https://github.com/christophgysin/pasystray/issues/48#issuecomment-191059056

Basically no systray icon is shown when it is launched from either the CLI or from KDE.

From the CLI, we get warnings:

```
** (pasystray:9207): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files

(pasystray:9207): pasystray-WARNING **: Error initializing Avahi: Daemon not running

(pasystray:9207): GLib-GObject-WARNING **: The property GtkButton:use-stock is deprecated and shouldn't be used anymore. It will be removed in a future version.

(pasystray:9207): GLib-GObject-WARNING **: The property GtkSettings:gtk-button-images is deprecated and shouldn't be used anymore. It will be removed in a future version.
```

But the program doesn't terminate.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13609
