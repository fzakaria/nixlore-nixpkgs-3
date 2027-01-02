From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolibarr: 24.0.4 -> lne_audit_init_20260601
Date: Sat, 02 Jan 2027 06:59:45 +0000
Message-ID: <610459.patch.1d67e6fd907d@nixpkgs.nixlore.dev>
In-Reply-To: <610459@nixpkgs.nixlore.dev>
References: <610459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610459/commits/1d67e6fd907ddb4750350d97416d73a14932a767
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dolibarr/dolibarr/compare/24.0.4...lne_audit_init_20260601

Changelog: https://github.com/Dolibarr/dolibarr/releases/tag/lne_audit_init_20260601
---
 pkgs/by-name/do/dolibarr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index b3e4a22ecd1a..2493ca7e0f5f 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
-  version = "24.0.4";
+  version = "lne_audit_init_20260601";
 
   src = fetchFromGitHub {
     owner = "Dolibarr";
     repo = "dolibarr";
     tag = finalAttrs.version;
-    hash = "sha256-tFHRiW6usKrR+8HhnX6pX/ooXlqI4mDQ5Y9cGO0myV0=";
+    hash = "sha256-AzUpePV3zTIaeqpjJz43wfPpvhJUrBh7DL6pN6ZgrR0=";
   };
 
   dontBuild = true;
