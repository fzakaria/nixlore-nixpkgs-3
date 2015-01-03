From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libfprint: add git version with patch for vfs5011
Date: Sat, 03 Jan 2015 16:54:43 +0000
Message-ID: <5550.patch.30cd59667b47@nixpkgs.nixlore.dev>
In-Reply-To: <5550@nixpkgs.nixlore.dev>
References: <5550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5550/commits/30cd59667b479bf659e4f74121bf8c49490e698f
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-lib-Add-VFS5011-driver.patch         | 7375 +++++++++++++++++
 .../libraries/libfprint/master.nix            |   28 +
 pkgs/top-level/all-packages.nix               |    2 +-
 3 files changed, 7404 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/libfprint/0001-lib-Add-VFS5011-driver.patch
 create mode 100644 pkgs/development/libraries/libfprint/master.nix

[nixlore: this patch is 349810 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/libfprint/0001-lib-Add-VFS5011-driver.patch b/pkgs/development/libraries/libfprint/0001-lib-Add-VFS5011-driver.patch
diff --git a/pkgs/development/libraries/libfprint/master.nix b/pkgs/development/libraries/libfprint/master.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/30cd59667b479bf659e4f74121bf8c49490e698f.patch
