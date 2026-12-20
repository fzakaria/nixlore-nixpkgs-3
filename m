From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-duo: 10.9.0 -> 10.11.0
Date: Sun, 20 Dec 2026 18:48:35 +0000
Message-ID: <605164.patch.f094c12d6dca@nixpkgs.nixlore.dev>
In-Reply-To: <605164@nixpkgs.nixlore.dev>
References: <605164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605164/commits/f094c12d6dca932fdcfdd523e50650888e36ed66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-duo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
index cc90c0c66de8..87f55bbfe045 100644
--- a/pkgs/by-name/gi/gitlab-duo/package.nix
+++ b/pkgs/by-name/gi/gitlab-duo/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gitlab-duo";
-  version = "10.9.0";
+  version = "10.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "editor-extensions";
     repo = "gitlab-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fWqB8TfW+jbSRrkH4VqQv2eG0i7wMCHXdYCYRqixtbA=";
+    hash = "sha256-5qYFr1HAJU1elD2h3pJoSyS4gb+BKKH4ML71Liy9z8o=";
   };
 
   # Upstream migrated from npm to bun (bun.lock) in v8.90.0. Vendor the fully
@@ -69,7 +69,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Required: keeping store paths out of the FOD output keeps the hash stable.
     dontFixup = true;
 
-    outputHash = "sha256-qWEKRLUlhXeZjA6AoEIyBL3bV42lNtiv+FE5Iykqb1Y=";
+    outputHash = "sha256-j9xBSV6H9Q/uUPPRi2Nbm54AORvkrO3lOAGGrQgwA54=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
