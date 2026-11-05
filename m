From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] slurm: 26-11-1-1 -> 26-11-2-1
Date: Thu, 05 Nov 2026 21:31:28 +0000
Message-ID: <583792.patch.6a4fe0804626@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/6a4fe0804626e0fb3830eadd12ecf2d937a928d6
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slurm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
index b631a34db1ed..fb9676b0c8c4 100644
--- a/pkgs/by-name/sl/slurm/package.nix
+++ b/pkgs/by-name/sl/slurm/package.nix
@@ -45,7 +45,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slurm";
-  version = "26-11-1-1";
+  version = "26-11-2-1";
 
   # N.B. We use github release tags instead of https://www.schedmd.com/downloads.php
   # because the latter does not keep older releases.
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "slurm";
     # The release tags use - instead of .
     tag = "slurm-${builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-/nhUhvMdXls1eiy7lvSNnvJ4thC+apjoDZczHIL+NZU=";
+    hash = "sha256-JPGBG4+7u2GY+huHgiS/7QRwg67JxF7RfrVfZDnkZFs=";
   };
 
   outputs = [
