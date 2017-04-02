From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [FYI] pykde4 broken on master
Date: Sun, 02 Apr 2017 00:06:52 +0000
Message-ID: <24548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24548
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

According to hydra ([Latest builds for job nixpkgs:trunk:kde4.pykde4.x86_64-linux](https://hydra.nixos.org/job/nixpkgs/trunk/kde4.pykde4.x86_64-linux/all?page=1)) `kde4.pykde4` is broken since 2017-03-10. I.e. the between 32bcda741a9f58d376ad1f1de0b051571cddc3d2 and 665a89c4a4d2b8c9b450da92a66aa23368fa5ec1. Looking at the history I suspect it was a0f3590c5bf23bd8ac877ff6b88d06163e4b1757 (pyqt4: 4.11.3 -> 4.12). Seems like it doesn't work with the new version...

cc @vbgl @FRidh @ttuegel @Phreedom @abbradar - Any ideas how we could fix this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24548
