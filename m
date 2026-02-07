From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libupnp: 1.14.25 -> 22.5.0
Date: Sat, 07 Feb 2026 07:33:11 +0000
Message-ID: <487871.patch.3b213951f411@nixpkgs.nixlore.dev>
In-Reply-To: <487871@nixpkgs.nixlore.dev>
References: <487871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487871/commits/3b213951f411e9ab5d34696af43e3b13ecab85b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libupnp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libupnp/package.nix b/pkgs/by-name/li/libupnp/package.nix
index 08da49dc2ccb..07d5f865d72c 100644
--- a/pkgs/by-name/li/libupnp/package.nix
+++ b/pkgs/by-name/li/libupnp/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libupnp";
-  version = "1.14.25";
+  version = "22.5.0";
 
   outputs = [
     "out"
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pupnp";
     repo = "pupnp";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-emMZKskaFYmLnIZLduHlZ5I3praaBgXY2JHLDAGPO28=";
+    hash = "sha256-s80iGabeAcAlf7nw7ehP2+A6zVIv0hygOBK+3feRL7Q=";
   };
 
   nativeBuildInputs = [
