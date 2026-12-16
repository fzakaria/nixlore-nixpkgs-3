From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solanum: 0-unstable-2026-12-09 -> 0-unstable-2026-12-15
Date: Wed, 16 Dec 2026 23:50:15 +0000
Message-ID: <603454.patch.1e0dca43438f@nixpkgs.nixlore.dev>
In-Reply-To: <603454@nixpkgs.nixlore.dev>
References: <603454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603454/commits/1e0dca43438f7fffb218a35c4d8ef05741ea8a18
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc09f7fb4c2873925d898696023708c4163fed0f)
---
 pkgs/by-name/so/solanum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
index 885942775455..3feb238bd04c 100644
--- a/pkgs/by-name/so/solanum/package.nix
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "solanum";
-  version = "0-unstable-2026-12-09";
+  version = "0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "solanum-ircd";
     repo = "solanum";
-    rev = "bf174f6e80c828a6019d5c2c0f35d93c95ad6b02";
-    hash = "sha256-LCqVLmM3W34fl8vDBavhmyLWxp4LE/F4etdrW6RRH+k=";
+    rev = "d7ad54b736a006ce5f10e556bc18ab7811105833";
+    hash = "sha256-98/sSRci5nLJTjZ5D0qZ3Cyd3AJhlTjjRsmxLnpJt0s=";
   };
 
   postPatch = ''
