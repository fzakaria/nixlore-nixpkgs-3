From: "navilan" <navilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: twmnd cant find libQt5Widgets.so.5
Date: Sun, 13 Nov 2016 16:26:52 +0000
Message-ID: <20387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20387
X-GitHub-Login: navilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
twmnd does not launch because qt5 library path is missing.

### Steps to reproduce

Install the twmn package and run twmnd.

## Technical details

twmnd works when I manually set the LD_LIBRARY_PATH to <qtbase>/lib.

* System: NixOS 16.09.931.33c388c4
* Nix version: 1.11.4
* Nixpkgs version:16.09.931.33c388c4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20387
