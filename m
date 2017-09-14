From: "01mf02" <01mf02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Video thumbnails in Dolphin (KDE) not shown
Date: Thu, 14 Sep 2017 17:30:48 +0000
Message-ID: <29384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29384
X-GitHub-Login: 01mf02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using Dolphin to browse a folder with videos, the video thumbnails are not shown.
On the other hand, image thumbnails are correctly shown. Manually creating video thumbnails with ffmpegthumbnailer also works.

### Steps to reproduce

* Set `services.xserver.desktopManager.plasma5.enable = true;` in configuration.nix
* Start Plasma.
* `wget http://www.engr.colostate.edu/me/facil/dynamics/files/flame.avi`
* `dolphin`
* Enable "Preview" option in Dolphin
* Observe that no thumbnail for `flame.avi` is shown

## Technical details

* System: NixOS: 17.03
* Nix version: 1.11.14
* Nixpkgs version: "17.03.1825.df7e518568"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29384
