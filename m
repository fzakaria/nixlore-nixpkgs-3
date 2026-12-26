From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curlconverter: 4.12.0 -> 5.0.0
Date: Sat, 26 Dec 2026 06:48:12 +0000
Message-ID: <607539.patch.fd1f5913d44a@nixpkgs.nixlore.dev>
In-Reply-To: <607539@nixpkgs.nixlore.dev>
References: <607539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607539/commits/fd1f5913d44aca7b165d92fad53c413b4ff5d946
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlconverter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/curlconverter/package.nix b/pkgs/by-name/cu/curlconverter/package.nix
index 776502e846d9..8aad997a59c4 100644
--- a/pkgs/by-name/cu/curlconverter/package.nix
+++ b/pkgs/by-name/cu/curlconverter/package.nix
@@ -5,16 +5,16 @@
 }:
 buildNpmPackage (final: {
   pname = "curlconverter";
-  version = "4.12.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "curlconverter";
     repo = "curlconverter";
     tag = "v${final.version}";
-    hash = "sha256-eJ8D5HkYSkWqQt/4UTv6/X6coLwcODde6xGEPQXgJRo=";
+    hash = "sha256-93JJ64n1CKoyxl/QyGAdKdlJZ5AjKPKymtOO8G3G1WE=";
   };
 
-  npmDepsHash = "sha256-UIbMvw8hkZxtSGInV2+Fjm4DZahrdGtSxi0Unhb5lh8=";
+  npmDepsHash = "sha256-PPgiYViHeAKXiF7/d1fv6kbrlHqC6u1GhMdugXbz5J8=";
 
   # Prevent the dependency tree-sitter-cli from running its install script, which has an impure network request: https://github.com/tree-sitter/tree-sitter/blob/fd77bda97a0ca05d124590833312e4103f985543/crates/cli/npm/install.js#L63
   npmFlags = [ "--ignore-scripts" ];
