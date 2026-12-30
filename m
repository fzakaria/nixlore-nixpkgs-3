From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fuzzel: 1.15.0 -> 1.15.1
Date: Wed, 30 Dec 2026 19:44:40 +0000
Message-ID: <609550.patch.9447df2c6539@nixpkgs.nixlore.dev>
In-Reply-To: <609550@nixpkgs.nixlore.dev>
References: <609550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609550/commits/9447df2c653966d44d1e90376ed8ef5bc765388d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuzzel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
index 300305cfaf3d..3f8e3723e17f 100644
--- a/pkgs/by-name/fu/fuzzel/package.nix
+++ b/pkgs/by-name/fu/fuzzel/package.nix
@@ -28,13 +28,13 @@ assert (svgSupport && svgBackend == "nanosvg") -> enableCairo;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fuzzel";
-  version = "1.15.0";
+  version = "1.15.1";
 
   src = fetchFromCodeberg {
     owner = "dnkl";
     repo = "fuzzel";
     rev = finalAttrs.version;
-    hash = "sha256-krlBdIu/WhIep5YyhkGiq0csb/Z2bf6sQWTxqOP1j14=";
+    hash = "sha256-BtA5w2sNHMs7wPVrQgWJupwDflmaqPMYxwif4mXItyM=";
   };
 
   depsBuildBuild = [
