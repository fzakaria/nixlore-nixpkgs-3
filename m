From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau: 0.748 -> 0.750
Date: Tue, 15 Dec 2026 07:18:50 +0000
Message-ID: <602659.patch.784d6b3f5f9a@nixpkgs.nixlore.dev>
In-Reply-To: <602659@nixpkgs.nixlore.dev>
References: <602659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602659/commits/784d6b3f5f9afe456ef4e08730ee64ccd677852d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index c7495f40214b..e242d985533f 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luau";
-  version = "0.748";
+  version = "0.750";
 
   src = fetchFromGitHub {
     owner = "luau-lang";
     repo = "luau";
     tag = finalAttrs.version;
-    hash = "sha256-5pG5zyl42TJAW9+dyCb9h3VrOnDFQ114ZAUZ3wU+vdQ=";
+    hash = "sha256-hs54BKP9SYs/04QJNlaHGBx88kpLeWCY74eZF+phBLA=";
   };
 
   nativeBuildInputs = [
