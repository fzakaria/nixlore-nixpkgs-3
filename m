From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: 45.39.3 -> 45.60.5
Date: Thu, 31 Dec 2026 09:06:00 +0000
Message-ID: <609749.patch.71973d5314f5@nixpkgs.nixlore.dev>
In-Reply-To: <609749@nixpkgs.nixlore.dev>
References: <609749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609749/commits/71973d5314f503bcb4f62ba38bdbaac31b9a1b38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renovate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index f22044ef19e0..374fcb8ba1cc 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -23,7 +23,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "45.39.3";
+  version = "45.60.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-c+H885gVKnRj34Lj5X8/SJQEE3fZTx+u4IigNXA5Vek=";
+    hash = "sha256-oaO36On1o642YYftx41aZCXBkMxhjapqharBtrjlD6M=";
   };
 
   postPatch = ''
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-OPFBZau9827ys8GBZf2yjF9yupZiqvaou+75b6ewsRM=";
+    hash = "sha256-FEPWjdxFn0MxhSH9ha0xqlyGdINeXBTPHjQ3Eu2oDws=";
   };
 
   # pnpm install gets run with --ignore-scripts so we need to manually build native dependencies (e.g. re2)
