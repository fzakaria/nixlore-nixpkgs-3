From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.8.14 -> 19.8.15
Date: Mon, 28 Dec 2026 03:17:12 +0000
Message-ID: <608325.patch.c04ce4091345@nixpkgs.nixlore.dev>
In-Reply-To: <608325@nixpkgs.nixlore.dev>
References: <608325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608325/commits/c04ce4091345ef496d49f720bfabf7e4645072e3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.8.14...v19.8.15

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.8.15
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 1d78b04cec95..82f612497c3d 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -33,7 +33,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.8.14";
+  version = "19.8.15";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -42,12 +42,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KNKXtfrSa1Zb4NhRSPAZV5X/jNPLFWRBntpguFUyCww=";
+    hash = "sha256-/ZYEo7MfyZWkIxs8O+4v5/1Hx66ftD5uPKZax1wdog0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-XCuL0oZKBPn4+JlLFleJA+/ZRPCQN7Rlsi51/KPjltk=";
+    hash = "sha256-w4nG8CdDwf63h2UjdabCCKd5/RehqrPFgeqQJx1RIQo=";
   };
 
   postPatch = ''
