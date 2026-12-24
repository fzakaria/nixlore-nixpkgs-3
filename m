From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartgit: 26.2.030 -> 26.2.032
Date: Thu, 24 Dec 2026 01:11:08 +0000
Message-ID: <606726.patch.0b558550a655@nixpkgs.nixlore.dev>
In-Reply-To: <606726@nixpkgs.nixlore.dev>
References: <606726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606726/commits/0b558550a6558e143d9a5a32e9fa6e446a9cd510
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index 608fd111749b..6c52c61c063a 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartgit";
-  version = "26.2.030";
+  version = "26.2.032";
 
   src = fetchurl {
     url = "https://download.smartgit.dev/smartgit/smartgit-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }-no-git-linux-amd64.tar.gz";
-    hash = "sha256-dEL4rzV1m7inzM7za1kmqQHlTtUsU0QMovl8nVCylvg=";
+    hash = "sha256-l7LPylFTYTKcUqmy0+Dg2Vq4UNdYhRkLbxmORxBI+1k=";
   };
 
   nativeBuildInputs = [
