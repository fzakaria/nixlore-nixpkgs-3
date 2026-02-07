From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libupnp: 1.14.25 -> 22.4.1
Date: Sat, 07 Feb 2026 07:33:11 +0000
Message-ID: <487871.patch.e8ec1a699cad@nixpkgs.nixlore.dev>
In-Reply-To: <487871@nixpkgs.nixlore.dev>
References: <487871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487871/commits/e8ec1a699cad50ab7b3aa2bbb938c8f11df09538
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libupnp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libupnp/package.nix b/pkgs/by-name/li/libupnp/package.nix
index 08da49dc2ccb..5e7b0e94c86d 100644
--- a/pkgs/by-name/li/libupnp/package.nix
+++ b/pkgs/by-name/li/libupnp/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libupnp";
-  version = "1.14.25";
+  version = "22.4.1";
 
   outputs = [
     "out"
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pupnp";
     repo = "pupnp";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-emMZKskaFYmLnIZLduHlZ5I3praaBgXY2JHLDAGPO28=";
+    hash = "sha256-+z/EATPZ2w5jTpyA3Vdji0SOqAWs7RmB6xD6oSFYmrU=";
   };
 
   nativeBuildInputs = [
