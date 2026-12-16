From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slurm: 26-11-0-1 -> 26-11-1-1
Date: Wed, 16 Dec 2026 06:14:32 +0000
Message-ID: <603073.patch.fc0b3bf19c97@nixpkgs.nixlore.dev>
In-Reply-To: <603073@nixpkgs.nixlore.dev>
References: <603073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603073/commits/fc0b3bf19c9782c0e241771dc9999e53a1a58c18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slurm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
index 1ae601b8b9eb..b631a34db1ed 100644
--- a/pkgs/by-name/sl/slurm/package.nix
+++ b/pkgs/by-name/sl/slurm/package.nix
@@ -45,7 +45,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slurm";
-  version = "26-11-0-1";
+  version = "26-11-1-1";
 
   # N.B. We use github release tags instead of https://www.schedmd.com/downloads.php
   # because the latter does not keep older releases.
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "slurm";
     # The release tags use - instead of .
     tag = "slurm-${builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-ZEol4naJcbpHqQYNQPuAIKKCvCMDToRFIPe48FybxoA=";
+    hash = "sha256-/nhUhvMdXls1eiy7lvSNnvJ4thC+apjoDZczHIL+NZU=";
   };
 
   outputs = [
