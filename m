From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: 45.39.3 -> 45.57.0
Date: Tue, 29 Dec 2026 16:15:47 +0000
Message-ID: <608993.patch.24952ac972ec@nixpkgs.nixlore.dev>
In-Reply-To: <608993@nixpkgs.nixlore.dev>
References: <608993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608993/commits/24952ac972ec87073de3a7976b4ed84bba284f42
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229161547._VN7_2BeFe4MfLCC-8YWGzqcUgaPJIo3Vtq1JeR1bEs@z>

Changelog: https://github.com/renovatebot/renovate/releases/tag/45.57.0
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/re/renovate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index f22044ef19e0..74ac9b875076 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -23,7 +23,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "45.39.3";
+  version = "45.57.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-c+H885gVKnRj34Lj5X8/SJQEE3fZTx+u4IigNXA5Vek=";
+    hash = "sha256-v7I4xiSymJHJScBaGlsv0YvLzg6Zg+qSIeqbVL+1d6Y=";
   };
 
   postPatch = ''
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-OPFBZau9827ys8GBZf2yjF9yupZiqvaou+75b6ewsRM=";
+    hash = "sha256-rETIczsEg0FEYiYkNS4FdYK1IX0PCvbNOCZyIew0FW4=";
   };
 
   # pnpm install gets run with --ignore-scripts so we need to manually build native dependencies (e.g. re2)
