From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zfs:Add option for zpool import -d, and set it to /dev/disk/by-id.
Date: Tue, 22 Dec 2015 23:38:11 +0000
Message-ID: <11890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11890
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two commits, taken together, amount to a no-op on -unstable.

I split them so that commit #9a82dd8 can reasonably be cherry-picked to 15.09, where it on its own should be a no-op.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11890
base-commit: cd7cfcc9a22fe61d7ff08befece3894225f8d064
