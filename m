From: "vodkya" <vodkya@vodkya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] tetrio-plus: 0.28.1 -> 0.28.5
Date: Fri, 18 Dec 2026 23:04:14 +0000
Message-ID: <604439.patch.c83ebd836d7b@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/c83ebd836d7bfa4c726eaa7979ccbb6fcc1cd669
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-plus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tetrio-plus/package.nix b/pkgs/by-name/te/tetrio-plus/package.nix
index ef3043271335..1c976c40a798 100644
--- a/pkgs/by-name/te/tetrio-plus/package.nix
+++ b/pkgs/by-name/te/tetrio-plus/package.nix
@@ -13,14 +13,14 @@
 }:
 
 let
-  version = "0.28.1";
-  tag = "electron-v${version}-tetrio-v${tetrio-desktop.version}";
+  version = "0.28.5";
+  tag = "electron-${version}-tetrio-v${tetrio-desktop.version}";
 
   src = fetchFromGitLab {
     owner = "UniQMG";
     repo = "tetrio-plus";
     inherit tag;
-    hash = "sha256-+yOqHH/RtzjVKHVpVsw2RhECMskCyAyWnjBJNslbGaw=";
+    hash = "sha256-syyKrIF7mnSBgo0TWZqA1L6HqATZwwKD9kLGuZXk/jk=";
   };
 
   offlineCache = fetchYarnDeps {
