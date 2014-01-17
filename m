From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] zfs: Misc fixes
Date: Fri, 17 Jan 2014 14:34:25 +0000
Message-ID: <1537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1537
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix libblkid detection and use it by default, instead of manually scanning every device in /dev.
  This fixes issues with importing certain ZFS pools, especially during boot.
- Fix minor filesystem corruption with gcc 4.8

Both ZFS patches were cherry-picked from upstream.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1537
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
