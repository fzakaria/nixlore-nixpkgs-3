From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] percona-server56: 5.6.43-84.3 -> 5.6.47-87.0
Date: Thu, 27 Feb 2020 00:11:48 +0000
Message-ID: <81151.patch.4403ebc1afe9@nixpkgs.nixlore.dev>
In-Reply-To: <81151@nixpkgs.nixlore.dev>
References: <81151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81151/commits/4403ebc1afe99c1233151c9c5dbccd40e22ebe71
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/percona/5.6.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/percona/5.6.x.nix b/pkgs/servers/sql/percona/5.6.x.nix
index 860c1f8e94f7..696cd5ebb2d5 100644
--- a/pkgs/servers/sql/percona/5.6.x.nix
+++ b/pkgs/servers/sql/percona/5.6.x.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "percona-server";
-  version = "5.6.43-84.3";
+  version = "5.6.47-87.0";
 
   src = fetchurl {
     url = "https://www.percona.com/downloads/Percona-Server-5.6/Percona-Server-${version}/source/tarball/percona-server-${version}.tar.gz";
-    sha256 = "1cc0lfmpq4pw90bcsszsygw06vd4j4bh3ph5x0yn3z7wddvmjlpw";
+    sha256 = "0wqxs224594zz7rnsvi4gda3yfbqxmip2vw76a0xvj0q9i63h09p";
   };
 
   buildInputs = [ cmake bison ncurses openssl zlib libaio perl ];
