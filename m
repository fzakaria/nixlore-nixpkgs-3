From: "V3RM1N" <mail@v3rm1n.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoat-desktop: 1.6.0 -> 1.7.0
Date: Wed, 16 Dec 2026 09:27:50 +0000
Message-ID: <603122.patch.aa1f9c37c2cc@nixpkgs.nixlore.dev>
In-Reply-To: <603122@nixpkgs.nixlore.dev>
References: <603122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603122/commits/aa1f9c37c2cc528c6d6751f386ddb66f84c7159c
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stoatchat/for-desktop/compare/v1.6.0...v1.7.0

Changelog: https://github.com/stoatchat/for-desktop/releases/tag/v1.7.0
---
 pkgs/by-name/st/stoat-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
index ebde3949979f..d34c2f3231e1 100644
--- a/pkgs/by-name/st/stoat-desktop/package.nix
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -23,14 +23,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stoat-desktop";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "stoatchat";
     repo = "for-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-WqoEk/tLoxWU2ofyJ3o14XY2lqdBZpHPMKfZ9AI5dEE=";
+    hash = "sha256-/eFVTvAvU0cfaTUgbPTQFCCD6dXZoauHf66n45OTweU=";
   };
 
   postPatch = ''
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     fetcherVersion = 4;
     pnpm = pnpm_11;
-    hash = "sha256-DvSlM26E2Bbv7cwchxeh3QbAaSx2D+8V0hAh7Eb2/Aw=";
+    hash = "sha256-JbPPQ6flo6v3HNuSwB13OsHhyv8XNTt+kOVec90xjzE=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
