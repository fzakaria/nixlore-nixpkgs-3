From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] numen: 0.7.0 -> 0.10.0
Date: Mon, 28 Dec 2026 23:49:56 +0000
Message-ID: <608733.patch.453c20b4a72d@nixpkgs.nixlore.dev>
In-Reply-To: <608733@nixpkgs.nixlore.dev>
References: <608733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608733/commits/453c20b4a72d8e8aed9f0786d270541d8047ba7a
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vicinaehq/numen/compare/v0.7.0...v0.10.0
---
 pkgs/by-name/nu/numen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/numen/package.nix b/pkgs/by-name/nu/numen/package.nix
index d8a0cfa3c7de..1417dcb2dd00 100644
--- a/pkgs/by-name/nu/numen/package.nix
+++ b/pkgs/by-name/nu/numen/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "numen";
-  version = "0.7.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "numen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+mz4dMdNgEx/GfGophP2B1WCrWonBrFFM1cF+pEz2h8=";
+    hash = "sha256-iY5VXN5j9/+aLs7Eu9zeKeTVRCc/MhdBzCv+GAIcikc=";
   };
 
   __structuredAttrs = true;
