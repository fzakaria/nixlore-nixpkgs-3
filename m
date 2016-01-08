From: "Tomas Vestelind" <tomas.vestelind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bird: correct sha256
Date: Fri, 08 Jan 2016 22:09:38 +0000
Message-ID: <12251.patch.7be028738bcc@nixpkgs.nixlore.dev>
In-Reply-To: <12251@nixpkgs.nixlore.dev>
References: <12251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12251/commits/7be028738bcc8820bada1d34ccc53fc90ea2c0b1
X-GitHub-Login: tvestelind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bird/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/bird/default.nix b/pkgs/servers/bird/default.nix
index 2d40f6a670a0..b73457293126 100644
--- a/pkgs/servers/bird/default.nix
+++ b/pkgs/servers/bird/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "ftp://bird.network.cz/pub/bird/${name}.tar.gz";
-    sha256 = "79d5c4254e25f5890626830ca42aae03735716bdf152ddd8368473d2b3c17b5d";
+    sha256 = "0pbvq6rx4ww46vcdslpiplb5fwq3mqma83434q38kx959qjw9mbr";
   };
 
   buildInputs = [ flex bison readline ];
