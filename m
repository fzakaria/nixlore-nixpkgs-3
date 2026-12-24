From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] llvmPackages_23: 23.1.6 -> 23.1.7
Date: Thu, 24 Dec 2026 09:41:47 +0000
Message-ID: <606832.patch.671faaecf0eb@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/671faaecf0ebb88e31886f2a25e728b02f083da5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094147.hBbs5PazjzTX82JrKEtRkOxdi-y8s4l9epJ9CLDE1aE@z>

(cherry picked from commit 69a87e1cc029236e4e8bf174db1e6bd67c78dd92)
---
 pkgs/development/compilers/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 78a4a8899602..91fedf50ce29 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,7 +27,7 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
-    "23.1.6".officialRelease.sha256 = "sha256-zhZdCo2xbt9G9wKTsLsjDZcdA+zn+fi9ygd0hkNe3Rc=";
+    "23.1.7".officialRelease.sha256 = "sha256-ludWHa9zIF44LOKUfviLpsiYQ19V+EUH9Q2qDhD4KXk=";
     "24.0.0-git".gitRelease = {
       rev = "90d1fabfcc3f99cb5438c260bafdfd5d4214c493";
       rev-version = "24.0.0-unstable-2026-11-22";
