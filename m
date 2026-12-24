From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mochi: 26.12.1 -> 26.12.2
Date: Thu, 24 Dec 2026 22:59:46 +0000
Message-ID: <607078.patch.3f533d488501@nixpkgs.nixlore.dev>
In-Reply-To: <607078@nixpkgs.nixlore.dev>
References: <607078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607078/commits/3f533d4885015688494b19af2aa12c74fdddc288
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2fd2964e229bbce20b7f23a2e5152a86ae5b4281)
---
 pkgs/by-name/mo/mochi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
index d8c23f564107..761b267cbdeb 100644
--- a/pkgs/by-name/mo/mochi/package.nix
+++ b/pkgs/by-name/mo/mochi/package.nix
@@ -12,14 +12,14 @@
 
 let
   pname = "mochi";
-  version = "26.12.1";
+  version = "26.12.2";
 
   linux = appimageTools.wrapType2 (finalAttrs: {
     inherit pname version meta;
 
     src = fetchurl {
       url = "https://download.mochi.cards/releases/Mochi-${version}.AppImage";
-      hash = "sha256-H4lcpLVq1uDBozTQXqLGbf/BZKpRjlKOXR+hmeHk6pM=";
+      hash = "sha256-BLXwOCru29LPAaOgXAtPTwEMp6vSweqCsjCDDZ6T/hY=";
     };
 
     extraPkgs = pkgs: [ libxshmfence ];
@@ -40,7 +40,7 @@ let
 
     src = fetchurl {
       url = "https://download.mochi.cards/releases/Mochi-${version}-arm64.dmg";
-      hash = "sha256-r7gpqGl11ZBfNWV6PQDrAz5GwyqKgX8ckcUVTM2L6mo=";
+      hash = "sha256-5fr9INppGzNfJ1NklcnRUo6SG00GYBzvuNfJXqCS2TM=";
     };
 
     sourceRoot = ".";
