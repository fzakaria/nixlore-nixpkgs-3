From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solanum: 0-unstable-2026-12-15 -> 0-unstable-2026-12-20
Date: Mon, 21 Dec 2026 19:58:47 +0000
Message-ID: <605684.patch.aebafe20e64d@nixpkgs.nixlore.dev>
In-Reply-To: <605684@nixpkgs.nixlore.dev>
References: <605684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605684/commits/aebafe20e64db542f8b376721e1fa7b51651d7ad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c605ef4b35d3e2d49edce792cb7bf39e04dd2f3)
---
 pkgs/by-name/so/solanum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
index 3feb238bd04c..850764712087 100644
--- a/pkgs/by-name/so/solanum/package.nix
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "solanum";
-  version = "0-unstable-2026-12-15";
+  version = "0-unstable-2026-12-20";
 
   src = fetchFromGitHub {
     owner = "solanum-ircd";
     repo = "solanum";
-    rev = "d7ad54b736a006ce5f10e556bc18ab7811105833";
-    hash = "sha256-98/sSRci5nLJTjZ5D0qZ3Cyd3AJhlTjjRsmxLnpJt0s=";
+    rev = "62bd42a18d9b72fecce0bc7140467cb9ee1ed0fe";
+    hash = "sha256-aJ0rf4AMa5HpuOwpggqPrbu6+Ftf3qTqXdVkrFqywAU=";
   };
 
   postPatch = ''
