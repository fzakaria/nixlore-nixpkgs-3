From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eslint_d: 15.1.1 -> 15.1.2
Date: Sun, 27 Dec 2026 13:10:16 +0000
Message-ID: <608041.patch.0e091216a69f@nixpkgs.nixlore.dev>
In-Reply-To: <608041@nixpkgs.nixlore.dev>
References: <608041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608041/commits/0e091216a69f275fb2865eb24c81ea84a05bf558
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/eslint_d/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/eslint_d/package.nix b/pkgs/by-name/es/eslint_d/package.nix
index 646181f1198b..f3c76e2dc24a 100644
--- a/pkgs/by-name/es/eslint_d/package.nix
+++ b/pkgs/by-name/es/eslint_d/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "eslint_d";
-  version = "15.1.1";
+  version = "15.1.2";
 
   src = fetchFromGitHub {
     owner = "mantoni";
     repo = "eslint_d.js";
     rev = "v${version}";
-    hash = "sha256-/b1dOUtaAHdpitlyEgbnJTeSGfJ1JwmaBxGSHL/kIpk=";
+    hash = "sha256-lXQmmpatDyzQ0JMwZXYigBRsu9lwDbKfkwQA57IRMfw=";
   };
 
-  npmDepsHash = "sha256-BUFoXWD3JrxdSDCtYlZYS3cxErEEq33jLm7T2kZivf4=";
+  npmDepsHash = "sha256-5JK1H4qm2riwcG+BoTgogdqYq/RvzWI6XKHXOD7Haw0=";
 
   dontNpmBuild = true;
 
