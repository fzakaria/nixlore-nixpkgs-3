From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler: 4.168.0 -> 4.173.1
Date: Mon, 14 Dec 2026 06:34:00 +0000
Message-ID: <602215.patch.d9f7ac5dceac@nixpkgs.nixlore.dev>
In-Reply-To: <602215@nixpkgs.nixlore.dev>
References: <602215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602215/commits/d9f7ac5dceac073770f123a7b17f6e531d9c74fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b1cf61d5ab65d129876b44161aa42e240867a98)
---
 pkgs/by-name/wr/wrangler/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index 42de1b8db122..2d745f71c7e8 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wrangler";
-  version = "4.168.0";
+  version = "4.173.1";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "workers-sdk";
     rev = "wrangler@${finalAttrs.version}";
-    hash = "sha256-h3HJ28PebJda8L1iYyfB4y32HT5Wjq+9gWOD2Low95g=";
+    hash = "sha256-uIxwfmNHolZKMW9ThVo2LVoIBVuxBmst3RRj+5TgnHE=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-y9vVWvFR/K0LUnpDb4V3sip1LKZC7oroTeclJYAODLE=";
+    hash = "sha256-JNnD6PXNS59LfVYF/ojxjWw/tL0knqMdVbxv5It2Ods=";
   };
   # pnpm packageManager version in workers-sdk root package.json may not match nixpkgs
   postPatch = ''
