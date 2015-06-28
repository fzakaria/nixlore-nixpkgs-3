From: "C0DEHERO" <codehero@nerdpol.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voxelands: 1504.01 -> 1506.00
Date: Sun, 28 Jun 2015 16:52:14 +0000
Message-ID: <8545.patch.cf98387f738b@nixpkgs.nixlore.dev>
In-Reply-To: <8545@nixpkgs.nixlore.dev>
References: <8545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8545/commits/cf98387f738b05aa801a0658ba5f82bad3865559
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/voxelands/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/voxelands/default.nix b/pkgs/games/voxelands/default.nix
index b6bd54f779df..7d96829f12b5 100644
--- a/pkgs/games/voxelands/default.nix
+++ b/pkgs/games/voxelands/default.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   name = "voxelands-${version}";
-  version = "1504.01";
+  version = "1506.00";
 
   src = fetchurl {
       url = "http://voxelands.com/downloads/${name}-src.tar.bz2";
-      sha256 = "17jv2pz0mbkkf7jw3jcpix8hb46b382hc7vki42n9rrdynydq5zp";
+      sha256 = "0j82zidxv2rzx7fmw5z27nfldqkixbrs1f6l3fs433xr3d05406y";
   };
 
   cmakeFlags = [
