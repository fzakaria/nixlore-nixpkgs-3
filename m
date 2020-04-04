From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: transmission-qt
Date: Sat, 04 Apr 2020 23:07:04 +0000
Message-ID: <84290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84290
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The QT variant of the Transmission bittorrent client.

**Metadata**

* homepage URL: https://transmissionbt.com/
* source URL: https://github.com/transmission/transmission
* license: GPL-2.0 or GPL-3.0
* platforms: linux

The QT client notably is able to connect to a remote daemon a bit like `transmission-remote-gtk`, but also rename remote files, a feature missing from both `transmission-remote-gtk` and `transmission-remote-cli` as far as I can tell. `stig` has this feature, but is not a graphical client and also doesn't build successfully right now.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84290
