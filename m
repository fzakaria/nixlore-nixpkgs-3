From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgbds: 1.0.4 -> 1.0.5
Date: Fri, 25 Dec 2026 12:25:24 +0000
Message-ID: <607200.patch.16d5dbef9c33@nixpkgs.nixlore.dev>
In-Reply-To: <607200@nixpkgs.nixlore.dev>
References: <607200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607200/commits/16d5dbef9c33d2f5dfbe76e2cdc1b43a1ff06315
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgbds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rg/rgbds/package.nix b/pkgs/by-name/rg/rgbds/package.nix
index 45a0215e0c4a..889b45789896 100644
--- a/pkgs/by-name/rg/rgbds/package.nix
+++ b/pkgs/by-name/rg/rgbds/package.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rgbds";
-  version = "1.0.4";
+  version = "1.0.5";
   src = fetchFromGitHub {
     owner = "gbdev";
     repo = "rgbds";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NNw0ZsUEpbmTGq8GZqAszi3Im1Pj331xNSYa7Aq2wWM=";
+    hash = "sha256-QvMFas+TzFDfRaxeHdBCHdvkyS4U3wNOU4yTvciB5IY=";
   };
   nativeBuildInputs = [
     bison
