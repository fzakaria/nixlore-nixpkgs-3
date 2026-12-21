From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_23: 23.1.7 -> 23.1.8
Date: Mon, 21 Dec 2026 00:32:38 +0000
Message-ID: <605274.patch.6a6915bc19a3@nixpkgs.nixlore.dev>
In-Reply-To: <605274@nixpkgs.nixlore.dev>
References: <605274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605274/commits/6a6915bc19a31f7bb77d5fff729331400b49f431
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://discourse.llvm.org/t/llvm-23-1-8-released/93199
diff: https://github.com/llvm/llvm-project/compare/llvmorg-23.1.7...llvmorg-23.1.8

there will be one final point release of the llvm 23 release series on
2027-01-12.
---
 pkgs/development/compilers/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index a6afe3c177f0..7cbee93d80da 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -26,7 +26,7 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
-    "23.1.7".officialRelease.sha256 = "sha256-ludWHa9zIF44LOKUfviLpsiYQ19V+EUH9Q2qDhD4KXk=";
+    "23.1.8".officialRelease.sha256 = "sha256-47AghTA4ztcJ5bqfiU6bB38KW9Ue8g9vAmFbnwaFONw=";
     "24.0.0-git".gitRelease = {
       rev = "50f5877f083e1a37a3a9f584f6b8ddeb769698c6";
       rev-version = "24.0.0-unstable-2026-12-06";
