From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reposilite: 3.6.8 -> 3.6.9
Date: Fri, 18 Dec 2026 15:21:44 +0000
Message-ID: <604257.patch.cafb536caa9d@nixpkgs.nixlore.dev>
In-Reply-To: <604257@nixpkgs.nixlore.dev>
References: <604257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604257/commits/cafb536caa9dc1940871f4640829ed040b257bee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c4b9fc7eefac3adb3e884f4af841a0c972de619)
---
 pkgs/by-name/re/reposilite/package.nix  | 4 ++--
 pkgs/by-name/re/reposilite/plugins.json | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
index 48b69c51264d..316e31f356a0 100644
--- a/pkgs/by-name/re/reposilite/package.nix
+++ b/pkgs/by-name/re/reposilite/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "Reposilite";
-  version = "3.6.8";
+  version = "3.6.9";
 
   src = fetchurl {
     url = "https://maven.reposilite.com/releases/com/reposilite/reposilite/${finalAttrs.version}/reposilite-${finalAttrs.version}-all.jar";
-    hash = "sha256-TfUN5b4udyyqlXRSXyrcVLu/bCs0w6zUA2Ms/qFZceg=";
+    hash = "sha256-yIg1pp0ex+mbs0pIgVXiIx50Iae7DYB3duDxuCAwTL0=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/re/reposilite/plugins.json b/pkgs/by-name/re/reposilite/plugins.json
index 6e6f736d046a..5567f1423183 100644
--- a/pkgs/by-name/re/reposilite/plugins.json
+++ b/pkgs/by-name/re/reposilite/plugins.json
@@ -1,6 +1,6 @@
 {
   "checksum": "sha256-HprBnE5TAD9twBMlzLL96XgjDN+DFHt2z5+KR91Y1MU=",
-  "groovy": "sha256-qyWebYXRkSY5dsfLJ2TQPjOmzvBVEfE3LkSnP7juukE=",
+  "groovy": "sha256-m2Yvdzv1a0MwN+vgFD8+Cdj/Lldq+zJC9l3bsYnXC/I=",
   "migration": "sha256-WKL2tLNx86tXkjvoowzGrPnYrl7WlJtVeuyMwWq9gP0=",
   "prometheus": "sha256-pzX8rTZ2vOg176wjecr3h7deB4lzSOT74syod4AxNF4=",
   "swagger": "sha256-FBshJKrHiA2E2ePKDQv/zO7DXINWXT5frpc8CjShBE0="
