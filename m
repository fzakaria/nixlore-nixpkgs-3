From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] millennium: 3.8.0 -> 3.10.0
Date: Fri, 01 Jan 2027 03:18:39 +0000
Message-ID: <610033.patch.77e59785f950@nixpkgs.nixlore.dev>
In-Reply-To: <610033@nixpkgs.nixlore.dev>
References: <610033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610033/commits/77e59785f9505c7e7fb7894b9226c85a0eebad3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/millennium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index 7247ecce9f04..f21ada5754cf 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -29,7 +29,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium";
-  version = "3.8.0";
+  version = "3.10.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "SteamClientHomebrew";
     repo = "Millennium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SOkDlY1MXYbGr9AWO0iB3zcxl4SJ6w4A8kuIazCVMMY=";
+    hash = "sha256-0t++Q/fNO/Zor3xWdcYW0yGR3Je+3T9PODw+Mopew5w=";
   };
 
   nativeBuildInputs = [
