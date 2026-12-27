From: "vodkya" <vodkya@vodkya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetrio-plus: 0.28.1 -> 0.28.5
Date: Sun, 27 Dec 2026 02:10:31 +0000
Message-ID: <607857.patch.907933ea7b6d@nixpkgs.nixlore.dev>
In-Reply-To: <607857@nixpkgs.nixlore.dev>
References: <607857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607857/commits/907933ea7b6dd393338629647ff93e0bfafcc7a4
X-GitHub-Login: vodkya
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
