From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.aeneas: 2026.12.06-7d2dc39 -> 2026.12.23-6aaefc2
Date: Sat, 12 Dec 2026 15:54:15 +0000
Message-ID: <601407.patch.eabc10fb622a@nixpkgs.nixlore.dev>
In-Reply-To: <601407@nixpkgs.nixlore.dev>
References: <601407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601407/commits/eabc10fb622a73803e3cb3735ba614152726db00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep aeneas in sync with charon 2026.12.23: the 7d2dc39 suffix tag no longer exists upstream, use 6aaefc2.

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/ocaml-modules/aeneas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/aeneas/default.nix b/pkgs/development/ocaml-modules/aeneas/default.nix
index 46db2fc7e857..72ee953eb408 100644
--- a/pkgs/development/ocaml-modules/aeneas/default.nix
+++ b/pkgs/development/ocaml-modules/aeneas/default.nix
@@ -18,7 +18,7 @@
 buildDunePackage (finalAttrs: {
   pname = "aeneas";
   # Keep aeneas and charon in sync
-  version = "${charon.version}-7d2dc39";
+  version = "${charon.version}-6aaefc2";
   __structuredAttrs = true;
 
   minimalOCamlVersion = "5.1";
@@ -27,7 +27,7 @@ buildDunePackage (finalAttrs: {
     owner = "AeneasVerif";
     repo = "aeneas";
     tag = "nightly-${finalAttrs.version}";
-    hash = "sha256-m+M+yrAJ/iK/6+xNiQpDKppyhngAG1zcWEFdW51ycgo=";
+    hash = "sha256-v3roeH+omGf+Yzi41lNzQkeHorOb6y/yF/72n3eHNQk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
