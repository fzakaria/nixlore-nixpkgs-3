From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mochi: 26.11.2 -> 26.12.1
Date: Mon, 14 Dec 2026 10:09:11 +0000
Message-ID: <602262.patch.05d4ce3809d3@nixpkgs.nixlore.dev>
In-Reply-To: <602262@nixpkgs.nixlore.dev>
References: <602262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602262/commits/05d4ce3809d3813780298b0f55b5f8591381634f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 070270ecb5bdc6a3b783c72fec5b0b2d2b939280)
---
 pkgs/by-name/mo/mochi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
index f2fd7aeffc5f..d8c23f564107 100644
--- a/pkgs/by-name/mo/mochi/package.nix
+++ b/pkgs/by-name/mo/mochi/package.nix
@@ -12,14 +12,14 @@
 
 let
   pname = "mochi";
-  version = "26.11.2";
+  version = "26.12.1";
 
   linux = appimageTools.wrapType2 (finalAttrs: {
     inherit pname version meta;
 
     src = fetchurl {
       url = "https://download.mochi.cards/releases/Mochi-${version}.AppImage";
-      hash = "sha256-LVDb5sjTzr/smvLpzvyJ4C16FEEIFDbOLMmp5V4K+vE=";
+      hash = "sha256-H4lcpLVq1uDBozTQXqLGbf/BZKpRjlKOXR+hmeHk6pM=";
     };
 
     extraPkgs = pkgs: [ libxshmfence ];
@@ -40,7 +40,7 @@ let
 
     src = fetchurl {
       url = "https://download.mochi.cards/releases/Mochi-${version}-arm64.dmg";
-      hash = "sha256-+vNlaTwWw3qIoXM2IV9H8xKtUh46XAVLsDeK24HTDKA=";
+      hash = "sha256-r7gpqGl11ZBfNWV6PQDrAz5GwyqKgX8ckcUVTM2L6mo=";
     };
 
     sourceRoot = ".";
