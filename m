From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtorrent: 0.16.30 -> 0.16.33
Date: Fri, 01 Jan 2027 01:24:55 +0000
Message-ID: <610015.patch.4c34237b0ea9@nixpkgs.nixlore.dev>
In-Reply-To: <610015@nixpkgs.nixlore.dev>
References: <610015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610015/commits/4c34237b0ea9dd162109acc0aba2c950de6b2d59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtorrent-rakshasa/package.nix | 4 ++--
 pkgs/by-name/rt/rtorrent/package.nix            | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rakshasa/package.nix b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
index c278ec198a79..9874fa0fb5dd 100644
--- a/pkgs/by-name/li/libtorrent-rakshasa/package.nix
+++ b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtorrent-rakshasa";
-  version = "0.16.30";
+  version = "0.16.33";
 
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rakshasa";
     repo = "libtorrent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K+4w7Q7JTWtgd2npyKSsmukRA47m7fGOpJLOY0l0T8Q=";
+    hash = "sha256-hWFm15FGKSnTDEDk2Ey+r/pPl3nMMZF/YudqPJlNIR8=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 23e4d65455d9..77be927f5b3b 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtorrent";
-  version = "0.16.30";
+  version = "0.16.33";
 
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rakshasa";
     repo = "rtorrent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XYBkBrbmwLg/t/SmuRigCz2dggMc/riU/2LPD10XA3M=";
+    hash = "sha256-dPhIhpdWYY8iYnXlmhi6RWmB3nu1tAvEQA+t5wcG858=";
   };
 
   outputs = [
