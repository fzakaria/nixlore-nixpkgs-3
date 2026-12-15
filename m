From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgschema: 1.15.0 -> 2.0.1
Date: Tue, 15 Dec 2026 00:22:33 +0000
Message-ID: <602584.patch.d89335215ea8@nixpkgs.nixlore.dev>
In-Reply-To: <602584@nixpkgs.nixlore.dev>
References: <602584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602584/commits/d89335215ea87e99cb6e1e4d673ebf28905ab2e1
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pgplex/pgschema/compare/v1.15.0...v2.0.1

Changelog: https://github.com/pgplex/pgschema/releases/tag/v2.0.1
---
 pkgs/by-name/pg/pgschema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
index a7c5b80a84f4..18635e1f2589 100644
--- a/pkgs/by-name/pg/pgschema/package.nix
+++ b/pkgs/by-name/pg/pgschema/package.nix
@@ -10,14 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgschema";
-  version = "1.15.0";
+  version = "2.0.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgplex";
     repo = "pgschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d6mGUv3Ih69VDZ3O5M/UDEDAdgaR0t7l1BPBefEiQMs=";
+    hash = "sha256-RUi9sRAqtmTpqTYPOwc7AY5MO8dV43t9kcVvYgL8p2c=";
   };
 
   # Adapted from $src/nix/pgschema.nix
