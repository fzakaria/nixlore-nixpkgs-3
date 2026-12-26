From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shaderc: add recutita as maintainer
Date: Sat, 26 Dec 2026 09:11:16 +0000
Message-ID: <607560.patch.508f1e35b1ba@nixpkgs.nixlore.dev>
In-Reply-To: <607560@nixpkgs.nixlore.dev>
References: <607560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607560/commits/508f1e35b1ba97ca918e7c4a7638b6bd6c6bbe05
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shaderc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shaderc/package.nix b/pkgs/by-name/sh/shaderc/package.nix
index 63fcc8f11e88..194d0e1593d1 100644
--- a/pkgs/by-name/sh/shaderc/package.nix
+++ b/pkgs/by-name/sh/shaderc/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Collection of tools, libraries and tests for shader compilation";
     inherit (finalAttrs.src.meta) homepage;
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ recutita ];
     platforms = lib.platforms.all;
     mainProgram = "glslc";
     pkgConfigModules = [
