From: "Ludovico" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwproton-bin: dwproton-11.0-19 -> dwproton-11.0-20
Date: Sun, 27 Dec 2026 02:48:24 +0000
Message-ID: <607870.patch.e608e4348f29@nixpkgs.nixlore.dev>
In-Reply-To: <607870@nixpkgs.nixlore.dev>
References: <607870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607870/commits/e608e4348f2967a0751f94e73ced797c4c30d6eb
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwproton-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
index 1b33b2a5be67..67b59e089221 100644
--- a/pkgs/by-name/dw/dwproton-bin/package.nix
+++ b/pkgs/by-name/dw/dwproton-bin/package.nix
@@ -8,14 +8,14 @@ mkProtonBinDerivation (finalAttrs: {
   steamDisplayName = "dwproton";
 
   pname = "dwproton-bin";
-  version = "dwproton-11.0-19";
+  version = "dwproton-11.0-20";
 
   variants = {
     "x86_64-linux" = {
       toolName = "${finalAttrs.version}-x86_64";
       src = fetchzip {
         url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
-        hash = "sha256-Da0T4XXmWgrLhgWe/UjRKvFErZShz0nImnM8KHjXGi0=";
+        hash = "sha256-1sQ7ryXJ+7YfltXP+0KNEINiMYvI58O9V2sQHm2JLwg=";
       };
     };
   };
