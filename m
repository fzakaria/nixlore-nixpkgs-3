From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack app exits with warnings immediately after running.
Date: Fri, 01 Mar 2019 05:18:02 +0000
Message-ID: <56563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56563
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Slack app does not run. Exits with warnings immediately after starting.

```
[ryan@nixos:~]$ slack

(slack:16846): Gtk-WARNING **: 23:15:14.592: Theme parsing error: gtk.css:127:35: The style property GtkButton:child-displacement-x is deprecated and shouldn't be used anymore. It will be removed in a future version

(slack:16846): Gtk-WARNING **: 23:15:14.592: Theme parsing error: gtk.css:128:35: The style property GtkButton:child-displacement-y is deprecated and shouldn't be used anymore. It will be removed in a future version

(slack:16846): Gtk-WARNING **: 23:15:14.592: Theme parsing error: gtk.css:132:46: The style property GtkScrolledWindow:scrollbars-within-bevel is deprecated and shouldn't be used anymore. It will be removed in a future version
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56563
