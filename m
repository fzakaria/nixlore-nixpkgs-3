From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flightgear: 2024.1.7 -> 2024.1.8
Date: Sun, 27 Dec 2026 08:19:20 +0000
Message-ID: <607953.patch.b7df36956b36@nixpkgs.nixlore.dev>
In-Reply-To: <607953@nixpkgs.nixlore.dev>
References: <607953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607953/commits/b7df36956b363828077df4b159bb03fb272bef09
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flightgear/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index eb97eff8b5c9..23423e4394c7 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -39,13 +39,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flightgear";
-  version = "2024.1.7";
+  version = "2024.1.8";
 
   src = fetchFromGitLab {
     owner = "flightgear";
     repo = "flightgear";
     tag = finalAttrs.version;
-    hash = "sha256-XboJDhFGvtht1ECFabrsXOUORY4zlawqMyHmH1QjImA=";
+    hash = "sha256-rHdpN1x167DIC+l8OCoiIsGP9cXyknqpewwGkI9Z10U=";
   };
 
   nativeBuildInputs = [
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
         owner = "flightgear";
         repo = "fgdata";
         tag = finalAttrs.version;
-        hash = "sha256-8MeQ/zbumwMMWEWs36ywkVJxjIBbCq5dA69GhpSXvv4=";
+        hash = "sha256-x3VTtZPW2drUTZG4yE4wYXee728eFegpbZOgwU89mNU=";
       };
 
       dontUnpack = true;
