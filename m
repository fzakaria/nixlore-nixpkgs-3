From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/68] ghcjs: regenerate extension
Date: Thu, 25 Dec 2014 03:06:32 +0000
Message-ID: <5463.patch.780ec2028338@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/780ec20283380bf0524978d03bd67d4b4aec1250
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 255c87768eaf..191ad7ab7636 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -260,8 +260,8 @@
         # This is the list of packages that are built into a booted ghcjs installation
         # It can be generated with the command:
         # nix-shell '<nixpkgs>' -A pkgs.haskellPackages_ghcjs.ghc --command "ghcjs-pkg list | sed -n 's/^    \(.*\)-\([0-9.]*\)$/\1_\2/ p' | sed 's/\./_/g' | sed 's/-\(.\)/\U\1/' | sed 's/^\([^_]*\)\(.*\)$/\1\2 = null;\n\1 = self.\1\2;/'"
-        Cabal_1_20_0_2 = null;
-        Cabal = self.Cabal_1_22_0_0;
+        Cabal_1_21_1_0 = null;
+        Cabal = self.Cabal_1_21_1_0;
         aeson_0_8_0_0 = null;
         aeson = self.aeson_0_8_0_0;
         array_0_5_0_0 = null;
@@ -276,8 +276,8 @@
         binary = self.binary_0_7_2_1;
         rts_1_0 = null;
         rts = self.rts_1_0;
-        # bytestring_0_10_4_1 = null;
-        # bytestring = self.bytestring_0_10_4_1;
+        bytestring_0_10_4_1 = null;
+        bytestring = self.bytestring_0_10_4_1;
         caseInsensitive_1_2_0_0 = null;
         caseInsensitive = self.caseInsensitive_1_2_0_0;
         containers_0_5_5_1 = null;
@@ -322,8 +322,8 @@
         stm = self.stm_2_4_3;
         syb_0_4_2 = null;
         syb = self.syb_0_4_2;
-        # templateHaskell_2_9_0_0 = null;
-        # templateHaskell = self.templateHaskell_2_9_0_0;
+        templateHaskell_2_9_0_0 = null;
+        templateHaskell = self.templateHaskell_2_9_0_0;
         text_1_1_1_3 = null;
         text = self.text_1_1_1_3;
         time_1_4_2 = null;
