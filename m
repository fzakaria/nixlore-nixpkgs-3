From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] doxygen: 1.17.0 -> 1.19.0
Date: Thu, 31 Dec 2026 17:41:09 +0000
Message-ID: <609911.patch.c3ea47670906@nixpkgs.nixlore.dev>
In-Reply-To: <609911@nixpkgs.nixlore.dev>
References: <609911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609911/commits/c3ea47670906dbbe7373d2013e0d6af78292f179
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://www.doxygen.nl/manual/changelog.html#log_1_19_0

diff: https://github.com/doxygen/doxygen/compare/Release_1_17_0...Release_1_19_0
---
 pkgs/by-name/do/doxygen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doxygen/package.nix b/pkgs/by-name/do/doxygen/package.nix
index 05ebd7a3f12f..aec4f3271379 100644
--- a/pkgs/by-name/do/doxygen/package.nix
+++ b/pkgs/by-name/do/doxygen/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "doxygen";
-  version = "1.17.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "doxygen";
     repo = "doxygen";
     tag = "Release_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-SSq/sFB9y2CFMeL58vgcHa2ulo+tPPUGT347ABoHoD4=";
+    hash = "sha256-VOrpTUmHJHHwVBxsuEqboSHG/2vquv7oZWVAMSLxvZg=";
   };
 
   # https://github.com/doxygen/doxygen/issues/10928#issuecomment-2179320509
