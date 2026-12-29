From: "Param Pal Singh" <singhparampal97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] but: 0.23.7 -> 0.23.8
Date: Tue, 29 Dec 2026 09:46:06 +0000
Message-ID: <608861.patch.64097cffde67@nixpkgs.nixlore.dev>
In-Reply-To: <608861@nixpkgs.nixlore.dev>
References: <608861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608861/commits/64097cffde67a7c071b1d56969de06dcadceb1ad
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Kimi K3)
---
 pkgs/by-name/bu/but/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/but/package.nix b/pkgs/by-name/bu/but/package.nix
index d860e89f77de..bf9b20fc7308 100644
--- a/pkgs/by-name/bu/but/package.nix
+++ b/pkgs/by-name/bu/but/package.nix
@@ -17,15 +17,15 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
   pname = "but";
-  version = "0.23.7";
+  version = "0.23.8";
   src = fetchFromGitHub {
     owner = "gitbutlerapp";
     repo = "gitbutler";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-2q7OBZmk7/R+uZ96k6PYIn3F1SyzN61D7/6p+LjYFbA=";
+    hash = "sha256-PeoI6FGNqvFTC5b3pklzNG9gvl+hp9lYPfVeeIXrD5U=";
   };
 
-  cargoHash = "sha256-8IJvzWCqHdP1DFCs0Uo5sjSjHn8Nfhd2j91dxcrljNk=";
+  cargoHash = "sha256-OcehwfEaYKnFPvSW/WN4BCBsWjdeYw79BG1rEaKEeqI=";
 
   nativeBuildInputs = [
     pkg-config
