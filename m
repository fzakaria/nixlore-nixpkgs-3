From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silicon: 0.5.3 -> 0.6.0
Date: Thu, 31 Dec 2026 13:10:05 +0000
Message-ID: <609814.patch.084e257bddde@nixpkgs.nixlore.dev>
In-Reply-To: <609814@nixpkgs.nixlore.dev>
References: <609814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609814/commits/084e257bdddeb15b1b775a53f4d3ad4dc14c0651
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silicon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silicon/package.nix b/pkgs/by-name/si/silicon/package.nix
index 0ae701d61a10..acd987eb7072 100644
--- a/pkgs/by-name/si/silicon/package.nix
+++ b/pkgs/by-name/si/silicon/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "silicon";
-  version = "0.5.3";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "Aloxaf";
     repo = "silicon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lwwbjSXW5uonJNZTAqTK14Ib4QDOD4puxY2CsiJk4/Q=";
+    hash = "sha256-XX2t7kTetiyuD4hBpwNRCqBPjbxJnAX/hEXNaPRLVsM=";
   };
 
-  cargoHash = "sha256-MpmGLhg00quz4mYkidLofpcZTVwxbgIThg5v2r4HIfs=";
+  cargoHash = "sha256-A8lhSjhEDnwzSi7ydaCvAIzjZ0h5mUQx61RjQRi2T6Q=";
 
   # Fix build with gcc15
   #   regparse.c:588:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_str_end_key *, st_str_end_key *)' [-Wincompatible-pointer-types]
