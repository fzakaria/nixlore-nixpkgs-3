From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmesh: 11.0.0 -> 12.0.0
Date: Sat, 19 Dec 2026 01:59:45 +0000
Message-ID: <604476.patch.fe1a2caa7c75@nixpkgs.nixlore.dev>
In-Reply-To: <604476@nixpkgs.nixlore.dev>
References: <604476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604476/commits/fe1a2caa7c750149789dc0e425c32e4abfbe3d23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmesh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openmesh/package.nix b/pkgs/by-name/op/openmesh/package.nix
index f342c4b7ebfe..cb82379dc9b0 100644
--- a/pkgs/by-name/op/openmesh/package.nix
+++ b/pkgs/by-name/op/openmesh/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openmesh";
-  version = "11.0.0";
+  version = "12.0.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.vci.rwth-aachen.de:9000";
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "OpenMesh";
     rev = "OpenMesh-${lib.versions.majorMinor finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-1FmAieCaskKaaAWjgEXr/CWpFxrhB2Rca1sXpxLrQHw=";
+    hash = "sha256-UyXNJpu2mF8E5AqLIcmWGoFD/Isg0KkypohU3MmAlJc=";
   };
 
   nativeBuildInputs = [ cmake ];
