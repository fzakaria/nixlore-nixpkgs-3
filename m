From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: 2.107.0 -> 2.108.0
Date: Thu, 17 Dec 2026 01:35:51 +0000
Message-ID: <603472.patch.6981a0f50394@nixpkgs.nixlore.dev>
In-Reply-To: <603472@nixpkgs.nixlore.dev>
References: <603472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603472/commits/6981a0f50394b0804cec51c471c7c34eaf494718
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cli/cli/compare/v2.107.0...v2.108.0

Changelog: https://github.com/cli/cli/releases/tag/v2.108.0
(cherry picked from commit c3e17d4715811de963fdab324244669cefdf6194)
---
 pkgs/by-name/gh/gh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index b0f18d118916..a3d1c876e0e4 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -14,7 +14,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh";
-  version = "2.107.0";
+  version = "2.108.0";
 
   __structuredAttrs = true;
   separateDebugInfo = true;
@@ -23,14 +23,14 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EcO1p3dw49IDQnFzhJdsPd/AWJWcYiwLc1tHefwLgeE=";
+    hash = "sha256-exNEKDBYg5YanzjihR2gIEpnSOsw4LndZoSP9aMZumw=";
 
     postCheckout = ''
       git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
     '';
   };
 
-  vendorHash = "sha256-D3ENR85VD6Q+3zBOA1M4TCuierFeXBgLmnuuVhRthH4=";
+  vendorHash = "sha256-m6SuTNfXLSZvvvwogZZAqsdtcUM79NgnZLjYRVT7fTY=";
 
   nativeBuildInputs = [
     installShellFiles
