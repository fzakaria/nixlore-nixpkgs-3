From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11: nvidia-settings can't find libXv.so.1 and dbus error
Date: Sun, 19 Feb 2017 02:09:18 +0000
Message-ID: <22983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22983
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As of 442b4d65c3, opening nvidia-settings in a terminal shows 

"** (nvidia-settings:2901): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files

ERROR: libXv setup error : libXv.so.1: cannot open shared object file: No such file or directory"

Note that nvidia-settings does still run

### Steps to reproduce
Update to nixpkgs master and rebuild, run nvidia-settings in terminal instance


## Technical details

* System: 17.03.git.833523d (Gorilla)
* Nix version: 1.11.6
* Nixpkgs version: git master 833523d958

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22983
