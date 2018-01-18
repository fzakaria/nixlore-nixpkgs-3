From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: Sayonara music player
Date: Thu, 18 Jan 2018 21:54:33 +0000
Message-ID: <34024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34024
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Package http://sayonara-player.com/index.php

Why:
- it has an interesting library management UI
- has useful filesystem-based library view
- generally nice-looking

Dependencies:
- quoting http://sayonara-player.com/howto-build.php
```
sudo apt-get install git cmake libgstreamer-plugins-bad-1.0-dev libgstreamer-plugins-base1.0-dev libgstreamer1.0-dev libtag1-dev pkg-config qtbase5-dev qttools5-dev qttools5-dev-tools zlib1g-dev 
```
- summary:  gstreamer, libtag, QT 5, zlib

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34024
