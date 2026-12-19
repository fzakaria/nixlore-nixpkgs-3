From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rapidraw: 1.7.4 -> 1.7.5
Date: Sat, 19 Dec 2026 11:04:13 +0000
Message-ID: <604608.patch.ce65a6038a6b@nixpkgs.nixlore.dev>
In-Reply-To: <604608@nixpkgs.nixlore.dev>
References: <604608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604608/commits/ce65a6038a6b93dafdfad1ec5d56c3b2398b0709
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219110413.94VW2DjQ4-uVlMGlrvB68-NrvY3GqeHIQxB2CArlM34@z>

Changelog: https://github.com/CyberTimon/RapidRAW/releases/tag/v1.7.5
---
 pkgs/by-name/ra/rapidraw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 17ef69ee48f3..7f328d25aa0e 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -62,16 +62,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
-  version = "1.7.4";
+  version = "1.7.5";
 
   src = fetchFromGitHub {
     owner = "CyberTimon";
     repo = "RapidRAW";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lWKSjZVcBrYAff8FvS+368GziNh2NmFImeCGkKJ4vIw=";
+    hash = "sha256-usMoZ6bsU5JYvEhKC9U7I52YX9eQwI9zx8SCzoBw5Dc=";
   };
 
-  cargoHash = "sha256-iQPyA1Qtk1Nq2j4gIasBuxxxBnYM+qqbEPWNNfrzSJg=";
+  cargoHash = "sha256-E/4s3hMRdZHL969fxhnju0z1QmPMOY4vrU54sMjCwN4=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
