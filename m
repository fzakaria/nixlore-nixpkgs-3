From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: 0.31.3 -> 0.32.0
Date: Sat, 19 Dec 2026 16:10:42 +0000
Message-ID: <604717.patch.d7191263eb75@nixpkgs.nixlore.dev>
In-Reply-To: <604717@nixpkgs.nixlore.dev>
References: <604717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604717/commits/d7191263eb75117f75ea767392b8600e7531127c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wandb/wandb/compare/v0.31.3...v0.32.0

Changelog: https://github.com/wandb/wandb/blob/v0.32.0/CHANGELOG.md
---
 pkgs/development/python-modules/wandb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index ee91ca89b686..e7a843d77ca1 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -88,12 +88,12 @@
 }:
 
 let
-  version = "0.31.3";
+  version = "0.32.0";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-sLdcCfFlMK0zwjPSpZZCeXAw13QRopnkPbVYArnX3cY=";
+    hash = "sha256-zmRjI8row+0VblcRhaa543HMRNyYyheVRk4yJH+BnfI=";
   };
 
   wandb-symon = rustPlatform.buildRustPackage {
