From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] bind: 9.20.31 -> 9.20.32
Date: Sun, 20 Dec 2026 22:54:52 +0000
Message-ID: <605251.patch.12e4479f939b@nixpkgs.nixlore.dev>
In-Reply-To: <605251@nixpkgs.nixlore.dev>
References: <605251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605251/commits/12e4479f939ba73237e297090e08d47d12b04380
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220225452.PeYEIyj54QF3lXD4vU5zFKHLEVdoyzcaCdke0ZZUL5U@z>

---
 pkgs/by-name/bi/bind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bind/package.nix b/pkgs/by-name/bi/bind/package.nix
index b98669801dea..58ea84abf435 100644
--- a/pkgs/by-name/bi/bind/package.nix
+++ b/pkgs/by-name/bi/bind/package.nix
@@ -30,11 +30,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bind";
-  version = "9.20.31";
+  version = "9.20.32";
 
   src = fetchurl {
     url = "https://downloads.isc.org/isc/bind9/${finalAttrs.version}/bind-${finalAttrs.version}.tar.xz";
-    hash = "sha256-m/7NUD7HkgnTIQU2iceU2p+Nupk6JOnNa9eqh830Ei8=";
+    hash = "sha256-MJsazdgs99oNQ8LUttmVpB+HZN7J338hSs3XQRmbvzw=";
   };
 
   outputs = [
