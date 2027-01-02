From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smemstat: 0.02.13 -> 0.02.14
Date: Sat, 02 Jan 2027 00:38:59 +0000
Message-ID: <610375.patch.d0ae33f99a02@nixpkgs.nixlore.dev>
In-Reply-To: <610375@nixpkgs.nixlore.dev>
References: <610375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610375/commits/d0ae33f99a026a05575630f50208f6d3ee3c2445
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smemstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smemstat/package.nix b/pkgs/by-name/sm/smemstat/package.nix
index 5554335899a4..d8ec69e2114b 100644
--- a/pkgs/by-name/sm/smemstat/package.nix
+++ b/pkgs/by-name/sm/smemstat/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "smemstat";
-  version = "0.02.13";
+  version = "0.02.14";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "smemstat";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-wxgw5tPdZAhhISbay8BwoL5zxZJV4WstDpOtv9umf54=";
+    hash = "sha256-z5sydtOThNm2b7XpsbdmS8o6VEw1w0kGeLtIYfXTrSo=";
   };
 
   buildInputs = [ ncurses ];
