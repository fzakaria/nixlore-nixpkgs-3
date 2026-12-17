From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stable-diffusion-cpp: 1203-da1c031 -> 1352-400a530
Date: Thu, 17 Dec 2026 07:11:09 +0000
Message-ID: <603531.patch.a61bb201e2af@nixpkgs.nixlore.dev>
In-Reply-To: <603531@nixpkgs.nixlore.dev>
References: <603531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603531/commits/a61bb201e2af35cd74931dc9ed04d479bd1519a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stable-diffusion-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index 1192b2b36109..b71f1231e0ff 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -44,7 +44,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "stable-diffusion-cpp";
-  version = "1203-da1c031";
+  version = "1352-400a530";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -58,7 +58,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "leejet";
     repo = "stable-diffusion.cpp";
     tag = "master-${finalAttrs.version}";
-    hash = "sha256-GCpGnp7HBDQB0H6TP7NdgOsHXykCSwceBYaA8G4N9sk=";
+    hash = "sha256-2GNqq9XyLMcs4A6a91jsOhmdGTp46oHKlH/zhHBCd/A=";
     fetchSubmodules = true;
   };
 
