From: "Travis Whitaker" <pi.boy.travis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] GHCJS: Build on Hydra
Date: Sat, 28 Sep 2019 18:12:41 +0000
Message-ID: <69886.patch.5641dedb3a2b@nixpkgs.nixlore.dev>
In-Reply-To: <69886@nixpkgs.nixlore.dev>
References: <69886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69886/commits/5641dedb3a2bececfdec2c50fb8498170667d172
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs-ng/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/ghcjs-ng/default.nix b/pkgs/development/compilers/ghcjs-ng/default.nix
index e668be8e0740..747ea5cf77f4 100644
--- a/pkgs/development/compilers/ghcjs-ng/default.nix
+++ b/pkgs/development/compilers/ghcjs-ng/default.nix
@@ -104,5 +104,4 @@ in stdenv.mkDerivation {
 
     meta.platforms = passthru.bootPkgs.ghc.meta.platforms;
     meta.maintainers = [lib.maintainers.elvishjerricco];
-    meta.hydraPlatforms = [];
   }
