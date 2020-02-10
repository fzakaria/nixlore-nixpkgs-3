From: =?utf-8?q?Sigrid_Hafl=C3=ADnud=C3=B3ttir?= <ftrvxmtrx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yoshimi: 1.6.1 -> 1.7.0.1
Date: Mon, 10 Feb 2020 10:34:17 +0000
Message-ID: <79694.patch.6808f48dfd34@nixpkgs.nixlore.dev>
In-Reply-To: <79694@nixpkgs.nixlore.dev>
References: <79694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79694/commits/6808f48dfd348934405bb97a64e8b8d95801f21b
X-GitHub-Login: ftrvxmtrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/yoshimi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/yoshimi/default.nix b/pkgs/applications/audio/yoshimi/default.nix
index 0cd512e5093c..40691be1a0c9 100644
--- a/pkgs/applications/audio/yoshimi/default.nix
+++ b/pkgs/applications/audio/yoshimi/default.nix
@@ -6,11 +6,11 @@ assert stdenv ? glibc;
 
 stdenv.mkDerivation  rec {
   pname = "yoshimi";
-  version = "1.6.1";
+  version = "1.7.0.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/yoshimi/${pname}-${version}.tar.bz2";
-    sha256 = "044k2pcdsb43znc8q63mc4niggpain7wl9s5c4sgsfmrjh0bjapj";
+    sha256 = "1pkqrrr51vlxh96vy0c0rf5ijjvymys4brsw9rv1bdp1bb8izw6c";
   };
 
   buildInputs = [
