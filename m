From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: 5.0.11 -> 5.0.12
Date: Mon, 21 Dec 2026 18:43:10 +0000
Message-ID: <605646.patch.d8307333b31d@nixpkgs.nixlore.dev>
In-Reply-To: <605646@nixpkgs.nixlore.dev>
References: <605646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605646/commits/d8307333b31dc92f5ec2182ab0283c7f6b8c3de8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/node-red/node-red/compare/5.0.11...5.0.12

Changelog: https://github.com/node-red/node-red/blob/5.0.12/CHANGELOG.md
(cherry picked from commit 77671ec1a2561fc0b2d5b4b9285d55c1f56709d7)
---
 pkgs/by-name/no/node-red/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index 17e01d2e7061..21f972d89090 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "node-red";
-  version = "5.0.11";
+  version = "5.0.12";
 
   src = fetchFromGitHub {
     owner = "node-red";
     repo = "node-red";
     tag = version;
-    hash = "sha256-7t7A8SM8hPKZ6yf0tPsjoTsX47YJnuro9pUlSKCpX7g=";
+    hash = "sha256-ZFeCWYAJweZwY7mSj2tDM95AJU5qFw7t/eyIV6tn18I=";
   };
 
-  npmDepsHash = "sha256-RoG7RdiUwkNeJn6Aw5+3lysKbabVnD1xru7jeems57U=";
+  npmDepsHash = "sha256-ZF7RaTwBiGtvBpuOj0JetEWGLDH6MgHy1lxPSO9h+oE=";
 
   postPatch =
     let
