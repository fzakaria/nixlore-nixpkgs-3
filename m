From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] ytdownloader: 4.3.0 -> 5.0.0
Date: Thu, 24 Dec 2026 09:06:24 +0000
Message-ID: <606823.patch.2615bffaa239@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/2615bffaa2393aa3ae6ebb665e186a020936ce1f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdownloader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index 4e336e731133..6959699d2402 100644
--- a/pkgs/by-name/yt/ytdownloader/package.nix
+++ b/pkgs/by-name/yt/ytdownloader/package.nix
@@ -14,16 +14,16 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "ytDownloader";
-  version = "4.3.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "ytDownloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rxqk3n1fZlyB59Zmih3u7e9lqVXYsLazwKf6srODf7A=";
+    hash = "sha256-SI8TbmNluTfp2mrcNYmo9rWhTOX4QIAvGd0e2y8eR7o=";
   };
 
-  npmDepsHash = "sha256-ovlJhndus3oXtyxzJwwtkG2WT8PU1Ne6OV2j1UQSS2k=";
+  npmDepsHash = "sha256-E8PSrJKwzSKo0d78pBb/5Un1NO57F3BUjBYqgVaW1CM=";
   makeCacheWritable = true;
 
   nativeBuildInputs = [
