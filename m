From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.8.11 -> 19.8.14
Date: Thu, 24 Dec 2026 14:32:37 +0000
Message-ID: <606938.patch.74348d5b55ce@nixpkgs.nixlore.dev>
In-Reply-To: <606938@nixpkgs.nixlore.dev>
References: <606938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606938/commits/74348d5b55ce98047de8c105a0ec2340b41b22a1
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.8.11...v19.8.14

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.8.14
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 9eee86952e94..1d78b04cec95 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -33,7 +33,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.8.11";
+  version = "19.8.14";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -42,12 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z2EUGIsA/Uw0z3HA71QpMQEXUyESxB/rPTxfpo24T+M=";
+    hash = "sha256-KNKXtfrSa1Zb4NhRSPAZV5X/jNPLFWRBntpguFUyCww=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-ThKkaX6NuJJNzNDmQ6snKLDIwYEfLlsPIQ/hmfdFVEE=";
+    hash = "sha256-XCuL0oZKBPn4+JlLFleJA+/ZRPCQN7Rlsi51/KPjltk=";
   };
 
   postPatch = ''
