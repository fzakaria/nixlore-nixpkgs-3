From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-core-utils: 7.8.0 -> 7.9.0
Date: Wed, 23 Dec 2026 10:19:03 +0000
Message-ID: <606340.patch.d5e57c09aab4@nixpkgs.nixlore.dev>
In-Reply-To: <606340@nixpkgs.nixlore.dev>
References: <606340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606340/commits/d5e57c09aab4c13febfeb6acca071dd3e7d6e77a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b52f6e2c649396633d862e28561d573d57e4038)
---
 pkgs/by-name/no/node-core-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
index 409bb4a90ff7..da896e90d495 100644
--- a/pkgs/by-name/no/node-core-utils/package.nix
+++ b/pkgs/by-name/no/node-core-utils/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "node-core-utils";
-  version = "7.8.0";
+  version = "7.9.0";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "node-core-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xQT1dj3EGIF+Q3tWKbrmcDD359Mt34TYpl944M87H8k=";
+    hash = "sha256-mBeDBZB3hT2i39b416uk0hIuoPu96RTFcB7LULN8XAI=";
   };
 
-  npmDepsHash = "sha256-QkqY6O+JMyM5y0BZGghZOwwLySFoduhlBNdPV07I/ao=";
+  npmDepsHash = "sha256-m96GW6BJPUw03oTDglx6VMXlGtsolCkZyEyCJBD7Alk=";
 
   dontNpmBuild = true;
   dontNpmPrune = true;
