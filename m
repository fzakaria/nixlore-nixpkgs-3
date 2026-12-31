From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reposilite: 3.6.9 -> 3.6.10
Date: Thu, 31 Dec 2026 20:30:46 +0000
Message-ID: <609942.patch.c20cb7163aba@nixpkgs.nixlore.dev>
In-Reply-To: <609942@nixpkgs.nixlore.dev>
References: <609942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609942/commits/c20cb7163abaaa1a73fb66dfe999338bba351984
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c50ef4b0a4b65b16b4ca4e2d206e337162f8f975)
---
 pkgs/by-name/re/reposilite/package.nix  | 4 ++--
 pkgs/by-name/re/reposilite/plugins.json | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
index 316e31f356a0..afd0aa236343 100644
--- a/pkgs/by-name/re/reposilite/package.nix
+++ b/pkgs/by-name/re/reposilite/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "Reposilite";
-  version = "3.6.9";
+  version = "3.6.10";
 
   src = fetchurl {
     url = "https://maven.reposilite.com/releases/com/reposilite/reposilite/${finalAttrs.version}/reposilite-${finalAttrs.version}-all.jar";
-    hash = "sha256-yIg1pp0ex+mbs0pIgVXiIx50Iae7DYB3duDxuCAwTL0=";
+    hash = "sha256-nSCzHICTpZHtYAz6Jc2xUOF39KJnGm433M8CIGj36+o=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/re/reposilite/plugins.json b/pkgs/by-name/re/reposilite/plugins.json
index 5567f1423183..4ee55793d0b3 100644
--- a/pkgs/by-name/re/reposilite/plugins.json
+++ b/pkgs/by-name/re/reposilite/plugins.json
@@ -1,7 +1,7 @@
 {
-  "checksum": "sha256-HprBnE5TAD9twBMlzLL96XgjDN+DFHt2z5+KR91Y1MU=",
+  "checksum": "sha256-pV2qtSNbbwLnI8LrhnPXqddAwAm9sHQ8j2G47DcNbI8=",
   "groovy": "sha256-m2Yvdzv1a0MwN+vgFD8+Cdj/Lldq+zJC9l3bsYnXC/I=",
-  "migration": "sha256-WKL2tLNx86tXkjvoowzGrPnYrl7WlJtVeuyMwWq9gP0=",
-  "prometheus": "sha256-pzX8rTZ2vOg176wjecr3h7deB4lzSOT74syod4AxNF4=",
-  "swagger": "sha256-FBshJKrHiA2E2ePKDQv/zO7DXINWXT5frpc8CjShBE0="
+  "migration": "sha256-shLgZwZz7Qc8HPChgQ1j21fyW/0H8pchWd6WUbgDlXU=",
+  "prometheus": "sha256-M/byB7dcKteQAsZUzG4niNOaKnHtczIwFGLGRw4Yifc=",
+  "swagger": "sha256-k+3Rm2Hn5XGrEJzq5ApuanaYdJVyCleTjKPSACYYd2I="
 }
