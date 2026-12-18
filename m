From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sampo: 0.26.0 -> 0.27.0
Date: Fri, 18 Dec 2026 05:10:40 +0000
Message-ID: <604066.patch.60a15e042e39@nixpkgs.nixlore.dev>
In-Reply-To: <604066@nixpkgs.nixlore.dev>
References: <604066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604066/commits/60a15e042e392c54bc98176e245ad0df53a0ea9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sampo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sampo/package.nix b/pkgs/by-name/sa/sampo/package.nix
index 334569f340f3..0085e9f00b6a 100644
--- a/pkgs/by-name/sa/sampo/package.nix
+++ b/pkgs/by-name/sa/sampo/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sampo";
-  version = "0.26.0";
+  version = "0.27.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bruits";
     repo = "sampo";
     tag = "cargo-sampo-v${finalAttrs.version}";
-    hash = "sha256-/oPnR7IQ8+WhnZarK9ljIYkLAPoT986saU1s9k69DnI=";
+    hash = "sha256-yj+7sCp3t/zolmd9bZjDppAexpaANYnO95XrzsMXUWs=";
   };
 
-  cargoHash = "sha256-IwgeMhAUl7eHgUQv6zXcotXOrnr0cLtAiC/WUvMSv0Y=";
+  cargoHash = "sha256-GqEXl/TWNWr7x91xvppYeYpVHXcPNWAUzcoxRLzczv8=";
 
   nativeBuildInputs = [ pkg-config ];
 
