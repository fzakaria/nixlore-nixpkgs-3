From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightlocker: broken on second lock activation with systemd 243
Date: Wed, 25 Sep 2019 04:14:02 +0000
Message-ID: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There is an issue upstream https://github.com/the-cavalry/light-locker/issues/146.
This makes desktop use for users of lightdm and lightlocker unusable.
Currently Pantheon DE will mostly be affected as it's the default screenlocker.

**To Reproduce**
Steps to reproduce the behavior:
1. `light-locker-command -l` (do this twice)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69399
