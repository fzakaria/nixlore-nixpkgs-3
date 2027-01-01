From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: sdk-v0.0.5-unstable-2026-12-20 -> sdk-v0.0.5-unstable-2027-01-01
Date: Fri, 01 Jan 2027 17:36:50 +0000
Message-ID: <610231.patch.95a6ead99a0c@nixpkgs.nixlore.dev>
In-Reply-To: <610231@nixpkgs.nixlore.dev>
References: <610231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610231/commits/95a6ead99a0cfaaeefa21f3f28114793f61b3732
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 94f3ee6c6dc6..c3fcf0e3c5c5 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -60,7 +60,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "sdk-v0.0.5-unstable-2026-12-20";
+  version = "sdk-v0.0.5-unstable-2027-01-01";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -68,8 +68,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "a95f457a5f5f3a88b0ad125d4e6d45abf9c8f79b";
-    hash = "sha256-kfjKgtc9aEVpNm9HNvklm8tSFAKb3cOM9UoolJ+MISg=";
+    rev = "a9e12b1751959c5d2cc8278bd444b5c078214f1a";
+    hash = "sha256-LVmnYeWip2BRT/H1VU1jtGc78rG7N7SC85EceE4TSm0=";
   };
 
   node_modules = node_modules finalAttrs;
