From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yamlscript: 0.3.8 -> 0.3.9
Date: Fri, 18 Dec 2026 11:38:43 +0000
Message-ID: <604176.patch.383bc1770fad@nixpkgs.nixlore.dev>
In-Reply-To: <604176@nixpkgs.nixlore.dev>
References: <604176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604176/commits/383bc1770fad1b755ccdf392b79fc02d3889c595
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yamlscript/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yamlscript/package.nix b/pkgs/by-name/ya/yamlscript/package.nix
index bc71992dc68b..178634dac14b 100644
--- a/pkgs/by-name/ya/yamlscript/package.nix
+++ b/pkgs/by-name/ya/yamlscript/package.nix
@@ -6,11 +6,11 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "yamlscript";
-  version = "0.3.8";
+  version = "0.3.9";
 
   src = fetchurl {
     url = "https://github.com/yaml/yamlscript/releases/download/${finalAttrs.version}/yamlscript.cli-${finalAttrs.version}-standalone.jar";
-    hash = "sha256-og29c1r+BeCm1xmlbvVj+ikX6aYJuvRVBjng7r88l3Y=";
+    hash = "sha256-HMspA2472ymDVnv9mWN+GnvApixC5LkDcsMbc8mUMjM=";
   };
 
   extraNativeImageBuildArgs = [
