From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinchflat-ngx: 2026.12.0 -> 2026.12.1
Date: Wed, 23 Dec 2026 22:15:31 +0000
Message-ID: <606670.patch.e3fecce218e4@nixpkgs.nixlore.dev>
In-Reply-To: <606670@nixpkgs.nixlore.dev>
References: <606670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606670/commits/e3fecce218e4cf51b475d4d0b884597b74286f02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinchflat-ngx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
index 2c261f9085b7..3e0e85a3bbe1 100644
--- a/pkgs/by-name/pi/pinchflat-ngx/package.nix
+++ b/pkgs/by-name/pi/pinchflat-ngx/package.nix
@@ -20,13 +20,13 @@ let
 in
 beamPackages.mixRelease rec {
   pname = "pinchflat-ngx";
-  version = "2026.12.0";
+  version = "2026.12.1";
 
   src = fetchFromGitHub {
     owner = "TheBadFella";
     repo = "Pinchflat-NGX";
     tag = version;
-    hash = "sha256-OcQNw35wAURCZ0jds5rTHJUj/A3JI/5jSJu3T/0/d8U=";
+    hash = "sha256-P4s6MMxANGFOwCMDuYpgBtE4I2dOeTtM98byrJp5MvA=";
   };
 
   # force compile exqlite using our version
