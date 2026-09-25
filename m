From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] segger-ozone: 3.50a -> 3.52b
Date: Fri, 25 Sep 2026 00:48:52 +0000
Message-ID: <566686.patch.3564a5826335@nixpkgs.nixlore.dev>
In-Reply-To: <566686@nixpkgs.nixlore.dev>
References: <566686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566686/commits/3564a5826335848c7092ac9abee62a962c9b7e6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/segger-ozone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index dcbd65972d51..5fcd954af63e 100644
--- a/pkgs/by-name/se/segger-ozone/package.nix
+++ b/pkgs/by-name/se/segger-ozone/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "segger-ozone";
-  version = "3.50a";
+  version = "3.52b";
 
   src = fetchurl {
     url = "https://www.segger.com/downloads/jlink/Ozone_Linux_V${
       lib.replaceString "." "" finalAttrs.version
     }_x86_64.tgz";
-    hash = "sha256-pE9uaYwE0df/bOE5kgiBEiVZjUol3lvLKHMj1cPskDc=";
+    hash = "sha256-a+2kkmukXKTcCSSZm7WyzLITJBx4U9kc6ekiZGO46SU=";
   };
 
   nativeBuildInputs = [
