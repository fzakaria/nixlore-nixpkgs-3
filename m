From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_gui broken at run-time: Could not find the Qt platform plugin "xcb" in ""
Date: Wed, 07 Aug 2019 08:50:08 +0000
Message-ID: <66259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66259
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempts to run `wpa_gui` from the package `wpa_supplicant_gui` fail in recent versions of `master`, i.e. 8ac6b77eff2975f4d0fef2d8c8f6b927cdd300ed:

~~~
$ wpa_gui
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

zsh: abort      wpa_gui
~~~

Probably an issue similar to https://github.com/NixOS/nixpkgs/issues/65776.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66259
