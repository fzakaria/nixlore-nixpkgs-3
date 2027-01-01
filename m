From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_mixer: 1.2.12-unstable-2026-12-18 -> 1.2.12-unstable-2026-12-24
Date: Fri, 01 Jan 2027 05:02:35 +0000
Message-ID: <610054.patch.9a39894ea3e4@nixpkgs.nixlore.dev>
In-Reply-To: <610054@nixpkgs.nixlore.dev>
References: <610054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610054/commits/9a39894ea3e406620ad0bc4e87758c414544f360
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_mixer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index 35189abb61a5..db50df5d0ac6 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_mixer";
-  version = "1.2.12-unstable-2026-12-18";
+  version = "1.2.12-unstable-2026-12-24";
 
   # word of caution: while there is a somewhat maintained SDL-1.2 branch on
   # https://github.com/libsdl-org/SDL_mixer, it switches from smpeg to mpg123 which
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_mixer";
-    rev = "7154cc1da7ba5d9793dc8b0c2555a5ae39dc7992";
-    hash = "sha256-kJg25mD6g5h9uDBLSfB6d0BoxGO0zbHBplKXcE+TelU=";
+    rev = "3edcc7a2869068f65e68591f0b450d1c0185d75b";
+    hash = "sha256-k5n9XQ8A6wITG6vumAainClrayWhdjpZYUvadaWsTs4=";
   };
 
   # Upstream does an okay job bumping these vendor dependencies, and we don't use them in nix anyways.
