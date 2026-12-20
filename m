From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scs: 3.3.2 -> 3.4.0
Date: Sun, 20 Dec 2026 17:36:14 +0000
Message-ID: <605137.patch.c46b49603bce@nixpkgs.nixlore.dev>
In-Reply-To: <605137@nixpkgs.nixlore.dev>
References: <605137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605137/commits/c46b49603bceb066e2891d200a5be3e084ce62d8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cvxgrp/scs/compare/3.3.2...3.4.0

Changelog: https://github.com/cvxgrp/scs/releases/tag/3.4.0
---
 pkgs/by-name/sc/scs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scs/package.nix b/pkgs/by-name/sc/scs/package.nix
index ebd1f1566196..800fe669b882 100644
--- a/pkgs/by-name/sc/scs/package.nix
+++ b/pkgs/by-name/sc/scs/package.nix
@@ -14,7 +14,7 @@ assert (!blas.isILP64) && (!lapack.isILP64);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scs";
-  version = "3.3.2";
+  version = "3.4.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cvxgrp";
     repo = "scs";
     tag = finalAttrs.version;
-    hash = "sha256-WjyNL2l3J75Jao/0YjUvqgc2WZtuZyyFMebtdYn2ba4=";
+    hash = "sha256-yvCDi7hjOcaz4Dc7i0oDd9+R7fll6YIVcAMYwOC0CCs=";
   };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
