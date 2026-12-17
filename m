From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basex: 13.1 -> 13.2
Date: Thu, 17 Dec 2026 13:16:06 +0000
Message-ID: <603766.patch.8e95a849d7d4@nixpkgs.nixlore.dev>
In-Reply-To: <603766@nixpkgs.nixlore.dev>
References: <603766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603766/commits/8e95a849d7d4d55e6e10d78058c3d849ebeb6640
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basex/package.nix b/pkgs/by-name/ba/basex/package.nix
index 7f89a23b3e3f..7fd6bdc0722a 100644
--- a/pkgs/by-name/ba/basex/package.nix
+++ b/pkgs/by-name/ba/basex/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "basex";
-  version = "13.1";
+  version = "13.2";
 
   src = fetchurl {
     url = "http://files.basex.org/releases/${finalAttrs.version}/BaseX${
       builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version
     }.zip";
-    hash = "sha256-D5nnqsuXjkRFJdSdN3isVbIkKb/hHDorF9qoJXYLaI4=";
+    hash = "sha256-rZ/UVlRYO1+QgRcaNAMIGJKS4HEz4a0gn8eDJ4REH+I=";
   };
 
   nativeBuildInputs = [
