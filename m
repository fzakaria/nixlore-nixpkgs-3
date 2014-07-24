From: "Andrew Morsillo" <andrew@peeramid.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bump version to 0.40.05
Date: Thu, 24 Jul 2014 02:43:20 +0000
Message-ID: <3357.patch.911eb8d934a3@nixpkgs.nixlore.dev>
In-Reply-To: <3357@nixpkgs.nixlore.dev>
References: <3357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3357/commits/911eb8d934a31f60a6d58aca9fcf44719f92b30e
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/df2014.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/df2014.nix b/pkgs/games/dwarf-fortress/df2014.nix
index aecdb0a44e13..6a0d30ea89f4 100644
--- a/pkgs/games/dwarf-fortress/df2014.nix
+++ b/pkgs/games/dwarf-fortress/df2014.nix
@@ -4,11 +4,11 @@
 assert stdenv.system == "i686-linux";
 
 stdenv.mkDerivation rec {
-  name = "dwarf-fortress-0.40.04";
+  name = "dwarf-fortress-0.40.05";
 
   src = fetchurl {
-    url = "http://www.bay12games.com/dwarves/df_40_04_linux.tar.bz2";
-    sha256 = "0kzkq42mpih5lsv8bv98j8ls26a8sbb1amp8bnf04k63ai99b9zx";
+    url = "http://www.bay12games.com/dwarves/df_40_05_linux.tar.bz2";
+    sha256 = "1b9nd33yz5a945v9jyqii1k4s71i701m2d0h7fw6f5g9p6nvx43s";
   };
 
   phases = "unpackPhase patchPhase installPhase";
