From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] cups: 2.4.20 -> 2.4.21
Date: Thu, 24 Dec 2026 09:42:02 +0000
Message-ID: <606832.patch.9f5c1d2dd0e0@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/9f5c1d2dd0e0871ea1b80e924f6f7fcfa6cc31ee
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094202.z6wxAEQ4ebJXtsGzfuE3ixLoqc2VH3lMY8tFoffKMfY@z>

Diff: https://github.com/OpenPrinting/cups/compare/v2.4.20...v2.4.21

Changelog: https://github.com/OpenPrinting/cups/blob/v2.4.21/CHANGES.md
(cherry picked from commit a7e8b8436d939f458c5995a24cfce35d1275b178)
---
 pkgs/by-name/cu/cups/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 5edd554325a1..c846cdecc259 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cups";
-  version = "2.4.20";
+  version = "2.4.21";
 
   src = fetchurl {
     url = "https://github.com/OpenPrinting/cups/releases/download/v${finalAttrs.version}/cups-${finalAttrs.version}-source.tar.gz";
-    hash = "sha256-q02c1/PlgGAJHSsklyIj1kAWdfEcSbZav09u8x3qIv8=";
+    hash = "sha256-fsSM8qgYJmox+MOMtMmGxon3d2YF3oOzUqVecoG+pw8=";
   };
 
   __structuredAttrs = true;
