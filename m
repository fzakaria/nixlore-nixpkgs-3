From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.67 -> 6.18.68
Date: Mon, 14 Dec 2026 21:20:10 +0000
Message-ID: <602498.patch.048a72dce3cd@nixpkgs.nixlore.dev>
In-Reply-To: <602498@nixpkgs.nixlore.dev>
References: <602498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602498/commits/048a72dce3cd903d39b58959da186189dc289843
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.68-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.67-xanmod1..6.18.68-xanmod1?from_project_id=51590166

(cherry picked from commit 71359b68101c0abfd7218f6531f452c19cb5761c)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 8fd8e6773d58..332509dca7ca 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -17,8 +17,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.67";
-      hash = "sha256-QlUEcg5gtFUfJF2C3Pd0SYq7JaE2auVBjh8C+1rL5xE=";
+      version = "6.18.68";
+      hash = "sha256-yxuYgdOHVpZXDKVHWHMSzXB3nvp8dnGC3oDyx6yUOLY=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
