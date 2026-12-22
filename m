From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] omp: 19.8.10 -> 19.8.11
Date: Tue, 22 Dec 2026 20:03:04 +0000
Message-ID: <606099.patch.26c00300165b@nixpkgs.nixlore.dev>
In-Reply-To: <606099@nixpkgs.nixlore.dev>
References: <606099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606099/commits/26c00300165b5514a8807a0f08258c776498c0ea
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.8.10...v19.8.11

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.8.11
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 6a7825594ca3..97390c8943b2 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.8.10";
+  version = "19.8.11";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XDNvDAqLWq0GbUaLeHQcJeUFfpng8BOBqJQmtWnZ7SU=";
+    hash = "sha256-Z2EUGIsA/Uw0z3HA71QpMQEXUyESxB/rPTxfpo24T+M=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-2+d6GObtVepl4zLd3fRQSerAZlTCjH90f8L+vvXL/bM=";
+    hash = "sha256-ThKkaX6NuJJNzNDmQ6snKLDIwYEfLlsPIQ/hmfdFVEE=";
   };
 
   postPatch = ''
