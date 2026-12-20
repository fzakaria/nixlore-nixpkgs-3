From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.8.2 -> 19.8.6
Date: Sun, 20 Dec 2026 09:22:06 +0000
Message-ID: <605000.patch.8674b6a66205@nixpkgs.nixlore.dev>
In-Reply-To: <605000@nixpkgs.nixlore.dev>
References: <605000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605000/commits/8674b6a662054d17c29e3826c42c51143b236c48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index db566409f6e0..939364cdf720 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.8.2";
+  version = "19.8.6";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IDTzb1SkDGYMMG0zjl3m8D4KoFcXZy9GPRe4Qj6TTwc=";
+    hash = "sha256-LSFSjjCAGFvbE5GFoGZnyAzxrn87Fl44VJLsbjfKHLM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-jTw8u6aUvBWi3hr+IrWcGleST8DCcg4JYnq9vqn8S1A=";
+    hash = "sha256-+h0Kxf6rr6qLgeBiv0xnCbLrn8JiMFZMRZ6BHUjlk+I=";
   };
 
   postPatch = ''
