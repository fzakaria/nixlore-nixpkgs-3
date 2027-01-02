From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitoxide: 0.62.0 -> 0.63.0
Date: Sat, 02 Jan 2027 11:59:51 +0000
Message-ID: <610521.patch.58994afedcb7@nixpkgs.nixlore.dev>
In-Reply-To: <610521@nixpkgs.nixlore.dev>
References: <610521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610521/commits/58994afedcb71e446a06ec2815744132ddc94cbb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41b2ce31852372e95e48a73d7f1c8c11fceade45)
---
 pkgs/by-name/gi/gitoxide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitoxide/package.nix b/pkgs/by-name/gi/gitoxide/package.nix
index 102afce23e74..263bb924a50f 100644
--- a/pkgs/by-name/gi/gitoxide/package.nix
+++ b/pkgs/by-name/gi/gitoxide/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitoxide";
-  version = "0.62.0";
+  version = "0.63.0";
 
   src = fetchFromGitHub {
     owner = "GitoxideLabs";
     repo = "gitoxide";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5r3hDf/MEN3DCmIRpudi7N6SluJ7CRZhuT9luqeMnQI=";
+    hash = "sha256-B7mt4got6xa34BbtBSZFZU3RxKBChT71ThsynsUdyko=";
   };
 
-  cargoHash = "sha256-RGpIsz7/1/VQ6Octf09pvEmryVRu8VMDsKAcaNiWebI=";
+  cargoHash = "sha256-mQRztWBci2aI74pnAQF7hD+xb5WmdEndKx47jRnPFcc=";
 
   nativeBuildInputs = [
     cmake
