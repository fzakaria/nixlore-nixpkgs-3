From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM Setup Script
Date: Fri, 11 Dec 2015 04:53:45 +0000
Message-ID: <11622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11622
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to manage the setup scripts for SDDM? A custom `XSetup` script is needed to use NVIDIA Optimus driver without Bumblebee (which does not work in my case). I am using KDE plasma 5 so SDDM is preferred.

Side problem: Apparently SDDM theme "breeze" does not work as intended. I will test those on both 15.09 and unstable

Reference:
https://wiki.archlinux.org/index.php/NVIDIA_Optimus#SDDM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11622
