From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weighttp: fix sha256
Date: Wed, 20 Jul 2016 23:25:50 +0000
Message-ID: <17133.patch.dc7fdd77d4fb@nixpkgs.nixlore.dev>
In-Reply-To: <17133@nixpkgs.nixlore.dev>
References: <17133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17133/commits/dc7fdd77d4fbb497875caec3b32a4adeb916e9d8
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/weighttp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/weighttp/default.nix b/pkgs/tools/networking/weighttp/default.nix
index 3bf23275a180..b175892e6604 100644
--- a/pkgs/tools/networking/weighttp/default.nix
+++ b/pkgs/tools/networking/weighttp/default.nix
@@ -3,7 +3,7 @@ stdenv.mkDerivation {
   name = "weighttp-0.3";
   src = fetchurl {
     url = http://cgit.lighttpd.net/weighttp.git/snapshot/weighttp-0.3.tar.gz;
-    sha256 = "0gl83vnip3nj7fdgbwqkmrx7kxp51sri9jfiwd04q9iz8f9bsmz5";
+    sha256 = "09mrpwjnipmxayqzzhs110lipq41nsyk5pwp2rc6wnlj3266g6pi";
   };
 
   buildInputs = [ python libev ];
