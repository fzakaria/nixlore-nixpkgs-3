From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-fhs-chrootenv: add /etc/mtab -> /proc/mounts symlink
Date: Wed, 21 Oct 2015 19:36:46 +0000
Message-ID: <10520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10520
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to be able to run some programs (e.g. tune2fs) in the chroot.
AFAIK, using /etc/mtab is deprecated, but programs still use it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10520
base-commit: 6f156db45bf00766408c3631bedd447b7eabcdf1
