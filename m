From: "Ricardo Steijn" <ricardo.steijn97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] swayfx-unwrapped: remove ricarch97 from maintainers
Date: Thu, 31 Dec 2026 01:49:10 +0000
Message-ID: <609677.patch.365e62d23fe4@nixpkgs.nixlore.dev>
In-Reply-To: <609677@nixpkgs.nixlore.dev>
References: <609677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609677/commits/365e62d23fe4bf0706741a3d055cc46ecc8fc0f2
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayfx-unwrapped/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index 2a1ceae9ccc8..2c2338599248 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -145,9 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = finalAttrs.src.meta.homepage;
     changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      ricarch97
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "sway";
 
