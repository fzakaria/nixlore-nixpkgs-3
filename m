From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Renamed obsolete option services.xserver.videoDrivers to hardware.opengl.videoDrivers
Date: Tue, 18 Feb 2014 22:18:06 +0000
Message-ID: <1778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1778
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request renames all remaining occurrences of `services.xserver.videoDrivers` to `hardware.opengl.videoDrivers`. It also removes the obsolete option `services.xserver.videoDriver` at two places.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1778
base-commit: 8c83ae965fc81bc7c647ffbe705d4d5e7d2fbfe1
