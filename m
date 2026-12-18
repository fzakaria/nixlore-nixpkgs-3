From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.7.1 -> 19.8.2
Date: Fri, 18 Dec 2026 20:40:27 +0000
Message-ID: <604392.patch.9ebd42595959@nixpkgs.nixlore.dev>
In-Reply-To: <604392@nixpkgs.nixlore.dev>
References: <604392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604392/commits/9ebd42595959ff7363e49275fc97753ba16a5fec
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.7.1...v19.8.2

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.8.2
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 084c6f1c1bd5..db566409f6e0 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.7.1";
+  version = "19.8.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MTVyBgYnsmG/wUEg4fsw8rPD7ruf3+WOyta2pO9kmec=";
+    hash = "sha256-IDTzb1SkDGYMMG0zjl3m8D4KoFcXZy9GPRe4Qj6TTwc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-2fReTffd883zSniiDOGVX+igvW6NXQcVNdVdXAJq0hs=";
+    hash = "sha256-jTw8u6aUvBWi3hr+IrWcGleST8DCcg4JYnq9vqn8S1A=";
   };
 
   postPatch = ''
