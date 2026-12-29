From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aerospace: 0.21.3-Beta -> 0.23.0-Beta
Date: Tue, 29 Dec 2026 12:39:48 +0000
Message-ID: <608917.patch.e583974cb4e4@nixpkgs.nixlore.dev>
In-Reply-To: <608917@nixpkgs.nixlore.dev>
References: <608917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608917/commits/e583974cb4e461deb907af88629dd9843484f936
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nikitabobko/AeroSpace/releases/tag/v0.23.0-Beta
Diff: https://github.com/nikitabobko/AeroSpace/compare/v0.21.3-Beta...v0.23.0-Beta
---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index afc51089d28f..82cd20157d5a 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -11,14 +11,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aerospace";
-  version = "0.21.3-Beta";
+  version = "0.23.0-Beta";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${finalAttrs.version}/AeroSpace-v${finalAttrs.version}.zip";
-    hash = "sha256-JHXtF3IKUbge7z2cMBi4L9IruiByNPCIKugLe4ymvys=";
+    hash = "sha256-4qrUipy0/Macwv6Pz3ByNPpT2m/kpl2kCj+QzeBvA44=";
   };
 
   # Stripping replaces the signature on the vendor-signed app.
