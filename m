From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: 0.117.0 -> 0.118.0
Date: Mon, 21 Dec 2026 05:37:27 +0000
Message-ID: <605348.patch.729861591263@nixpkgs.nixlore.dev>
In-Reply-To: <605348@nixpkgs.nixlore.dev>
References: <605348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605348/commits/729861591263b688af8ab9e6042847422312aaf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index a3b25a783241..4ce9ce551911 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -26,16 +26,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # NOTE: when updating this to a new non-patch version, please also try to
   # update the plugins. Plugins only work if they are compiled for the same
   # major/minor version.
-  version = "0.117.0";
+  version = "0.118.0";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nushell";
     tag = finalAttrs.version;
-    hash = "sha256-+lA9T0Wa/K50qCfyGFdNlEmCZWCeBk8KcxIvDCKk2no=";
+    hash = "sha256-DdOtEMsPtjeKjaywPPIncMerh2obOda1AKGTJFK92Kc=";
   };
 
-  cargoHash = "sha256-0t1ubpyPiXucUlJ+Nwu2u3LZ15GtX6mF2kMy9HkbClw=";
+  cargoHash = "sha256-1qEJoOjA+OjSn6dMWnyIjbCkl91citQjCDz7XL4jvfY=";
 
   nativeBuildInputs = [
     pkg-config
