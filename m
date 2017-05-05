From: "bugworm" <bugworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Telegram Desktop doesn't work if installed from user space
Date: Fri, 05 May 2017 07:20:52 +0000
Message-ID: <25527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25527
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It gives me a strange error:
```
This application failed to start because it could not find or load the Qt platform plugin "xcb" in "".

Available platform plugins are: wayland-org.kde.kwin.qpa, minimal, offscreen, xcb, vnc.

Reinstalling the application may fix this problem.
[1]    1895 abort      telegram-desktop

```
Works fine if I add it to system config

### Steps to reproduce
`nix-env -iA nixos.tdesktop`
`telegram-desktop`


## Technical details

* System: NixOS: 17.03.1098.a162c6c828 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1098.a162c6c828"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25527
