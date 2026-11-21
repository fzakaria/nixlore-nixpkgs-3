From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] sandbox-runtime: 0.0.83 -> 0.0.84
Date: Sat, 21 Nov 2026 12:32:13 +0000
Message-ID: <591265.patch.74544969b497@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/74544969b497e65b0e86b1063c0df4030fc44b5c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123213.56FV4yS9zjaLKz6eaPYc2YT8XqciUolAzqf-U3DAUUU@z>

Diff: https://github.com/anthropics/sandbox-runtime/compare/v0.0.83...v0.0.84

Changelog: https://github.com/anthropics/sandbox-runtime/releases/tag/v0.0.84
---
 pkgs/by-name/sa/sandbox-runtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
index da9a14616be1..6a0962bb1c65 100644
--- a/pkgs/by-name/sa/sandbox-runtime/package.nix
+++ b/pkgs/by-name/sa/sandbox-runtime/package.nix
@@ -18,7 +18,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "sandbox-runtime";
-  version = "0.0.83";
+  version = "0.0.84";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -27,10 +27,10 @@ buildNpmPackage (finalAttrs: {
     owner = "anthropics";
     repo = "sandbox-runtime";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t+Xky8dJXu11C9Zdl2dAWl5FryYGbZDTdxVTm3xOfNc=";
+    hash = "sha256-QgUfIEF83XEmQzLOXjPwGh6T5zJj5uHG/Q3duxlFfTc=";
   };
 
-  npmDepsHash = "sha256-di2CbKfrlpiJWUgqSmklG3Uz+yxVFsSU2kBVb0U2cy0=";
+  npmDepsHash = "sha256-iHuClEHotxIzuN1HDUExwBvonfEgpA90ocjJZNOT3wU=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     stdenv.cc
