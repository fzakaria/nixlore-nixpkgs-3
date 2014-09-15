From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Fixed archive url and hash sum
Date: Mon, 15 Sep 2014 13:42:59 +0000
Message-ID: <4095.patch.629700eb2b86@nixpkgs.nixlore.dev>
In-Reply-To: <4095@nixpkgs.nixlore.dev>
References: <4095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4095/commits/629700eb2b86e406b9fb03895fc20a02f4cfbdc3
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 4b6885893415..472cc713f704 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -5,8 +5,8 @@ stdenv.mkDerivation rec {
   version = "3.1";
 
   src = fetchurl {
-    url = "https://github.com/Mudlet/Mudlet/archive/release_31.zip";
-    sha256 = "43cb70e5e559cb265440cd0e68e659ab102a3ebf98b9eb2061b6685e04a6449c";
+    url = "https://github.com/Mudlet/Mudlet/archive/6bc55dde0499cffab48b0021f27dcff1d57b0b66.zip";
+    sha256 = "c7b9a383d2cf393da730ce07ac8f06478eaec1fdf730054e837e58c598222d38";
   };
 
   buildInputs = [ pkgs.unzip qt5 lua5_1 hunspell libzip yajl boost ];
