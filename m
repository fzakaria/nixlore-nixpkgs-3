From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-core-utils: 7.9.0 -> 7.9.2
Date: Wed, 23 Dec 2026 10:49:39 +0000
Message-ID: <606349.patch.ff7a4a3493cb@nixpkgs.nixlore.dev>
In-Reply-To: <606349@nixpkgs.nixlore.dev>
References: <606349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606349/commits/ff7a4a3493cba1aed8339d183100f1d4695ed80b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e379f8514f812a440d2db827654aae766bf842f)
---
 pkgs/by-name/no/node-core-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-core-utils/package.nix b/pkgs/by-name/no/node-core-utils/package.nix
index da896e90d495..0dafbd9970e5 100644
--- a/pkgs/by-name/no/node-core-utils/package.nix
+++ b/pkgs/by-name/no/node-core-utils/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "node-core-utils";
-  version = "7.9.0";
+  version = "7.9.2";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "node-core-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mBeDBZB3hT2i39b416uk0hIuoPu96RTFcB7LULN8XAI=";
+    hash = "sha256-Yi/7Fc1hmVAYvw5NDL6WHawJq55E6/RQNnF9yAFu+pA=";
   };
 
-  npmDepsHash = "sha256-m96GW6BJPUw03oTDglx6VMXlGtsolCkZyEyCJBD7Alk=";
+  npmDepsHash = "sha256-OgJRXKeJHsMOSWq0zYRVcNRHflWyVgyvrkccP29kFMo=";
 
   dontNpmBuild = true;
   dontNpmPrune = true;
