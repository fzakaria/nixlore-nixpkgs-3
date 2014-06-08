From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Added maintainer for kochi-substitute.
Date: Sun, 08 Jun 2014 17:51:18 +0000
Message-ID: <2871.patch.18b9aff62299@nixpkgs.nixlore.dev>
In-Reply-To: <2871@nixpkgs.nixlore.dev>
References: <2871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2871/commits/18b9aff62299ef6bad2797db2cccb242d706d378
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/kochi-substitute/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/kochi-substitute/default.nix b/pkgs/data/fonts/kochi-substitute/default.nix
index ba5b64ffc836..63ead532d757 100644
--- a/pkgs/data/fonts/kochi-substitute/default.nix
+++ b/pkgs/data/fonts/kochi-substitute/default.nix
@@ -22,5 +22,6 @@ stdenv.mkDerivation {
     description = "Japanese font, a replacement for MS Gothic and MS Mincho.";
     homepage = http://sourceforge.jp/projects/efont/;
     license = stdenv.lib.licenses.unfreeRedistributable;
+    maintainers = [ stdenv.lib.maintainers.auntie ];
   };
 }
