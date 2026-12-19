From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_mixer: 1.2.12-unstable-2026-11-29 -> 1.2.12-unstable-2026-12-18
Date: Sat, 19 Dec 2026 20:50:45 +0000
Message-ID: <604793.patch.22e7bd49d3e7@nixpkgs.nixlore.dev>
In-Reply-To: <604793@nixpkgs.nixlore.dev>
References: <604793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604793/commits/22e7bd49d3e707981c8c40bb1f6eac10aff01e1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_mixer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index 71c602e78702..35189abb61a5 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_mixer";
-  version = "1.2.12-unstable-2026-11-29";
+  version = "1.2.12-unstable-2026-12-18";
 
   # word of caution: while there is a somewhat maintained SDL-1.2 branch on
   # https://github.com/libsdl-org/SDL_mixer, it switches from smpeg to mpg123 which
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_mixer";
-    rev = "f80faaf047ed51e61f9727b7dcc19048f94743d5";
-    hash = "sha256-qauDHwbStaOoIa+2MP+qwmGtjIY7yef6YYOHxjR5kDQ=";
+    rev = "7154cc1da7ba5d9793dc8b0c2555a5ae39dc7992";
+    hash = "sha256-kJg25mD6g5h9uDBLSfB6d0BoxGO0zbHBplKXcE+TelU=";
   };
 
   # Upstream does an okay job bumping these vendor dependencies, and we don't use them in nix anyways.
