From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] ruff: 0.17.7 -> 0.17.8
Date: Thu, 31 Dec 2026 11:25:00 +0000
Message-ID: <609787.patch.e40af94b1915@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/e40af94b19154f3498839c4c43f112aeec546a2a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112500.wF3GnSTU0doABFPULqNH9tzIwdAzoRZBgpU13oDCxok@z>

Diff: https://github.com/astral-sh/ruff/compare/0.17.7...0.17.8

Changelog: https://github.com/astral-sh/ruff/releases/tag/0.17.8
---
 pkgs/by-name/ru/ruff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index 17256942759d..e877abdb03b5 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -18,7 +18,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruff";
-  version = "0.17.7";
+  version = "0.17.8";
 
   __structuredAttrs = true;
 
@@ -26,12 +26,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "astral-sh";
     repo = "ruff";
     tag = finalAttrs.version;
-    hash = "sha256-WnCm1w6Y95FNADuBtFwAEGK/3XMRPmCQAA6gODeOChc=";
+    hash = "sha256-Po3jauepPt1uU2tkqU6f9JPrQ8KyM8pzBCMwGGSBT6k=";
   };
 
   cargoBuildFlags = [ "--package=ruff" ];
 
-  cargoHash = "sha256-ImsiJL0U/Wz3Gd4JQvQstnxpfBnMyWwQo/VTPOXkNn0=";
+  cargoHash = "sha256-wvNjilVOeF3k1Kvhouqdy1suILZj9p4yLEDbrE1OLD8=";
 
   nativeBuildInputs = [
     installShellFiles
