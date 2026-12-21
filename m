From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_23: 23.1.6 -> 23.1.7
Date: Mon, 21 Dec 2026 01:01:45 +0000
Message-ID: <605293.patch.a11e530144f3@nixpkgs.nixlore.dev>
In-Reply-To: <605293@nixpkgs.nixlore.dev>
References: <605293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605293/commits/a11e530144f3d8f540b1086a0f1bb9771dedb880
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69a87e1cc029236e4e8bf174db1e6bd67c78dd92)
---
 pkgs/development/compilers/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 54e1c6faacb8..06f023934018 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,7 +27,7 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
-    "23.1.6".officialRelease.sha256 = "sha256-zhZdCo2xbt9G9wKTsLsjDZcdA+zn+fi9ygd0hkNe3Rc=";
+    "23.1.7".officialRelease.sha256 = "sha256-ludWHa9zIF44LOKUfviLpsiYQ19V+EUH9Q2qDhD4KXk=";
     "24.0.0-git".gitRelease = {
       rev = "50f5877f083e1a37a3a9f584f6b8ddeb769698c6";
       rev-version = "24.0.0-unstable-2026-12-06";
