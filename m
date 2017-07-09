From: "Taeer Bar-Yam" <taeer@necsi.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asio: 1.10.6 -> 1.10.8
Date: Sun, 09 Jul 2017 18:30:46 +0000
Message-ID: <27263.patch.69289e8f2a46@nixpkgs.nixlore.dev>
In-Reply-To: <27263@nixpkgs.nixlore.dev>
References: <27263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27263/commits/69289e8f2a46f8a77cf816b793ec6908c4bce7ce
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/asio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/asio/default.nix b/pkgs/development/libraries/asio/default.nix
index 76ef5ff1d98e..dae8657388f7 100644
--- a/pkgs/development/libraries/asio/default.nix
+++ b/pkgs/development/libraries/asio/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, boost, openssl}:
 
 stdenv.mkDerivation rec {
-  name = "asio-1.10.6";
+  name = "asio-1.10.8";
 
   src = fetchurl {
     url = "mirror://sourceforge/asio/${name}.tar.bz2";
-    sha256 = "0phr6zq8z78dwhhzs3h27q32mcv1ffg2gyq880rw3xmilx01rmz0";
+    sha256 = "0jgdl4fxw0hwy768rl3lhdc0czz7ak7czf3dg10j21pdpfpfvpi6";
   };
 
   propagatedBuildInputs = [ boost ];
