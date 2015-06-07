From: "Tomasz Kontusz" <tomasz.kontusz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump sstp to 1.0.10
Date: Sun, 07 Jun 2015 22:24:39 +0000
Message-ID: <8212.patch.380c7d1f721b@nixpkgs.nixlore.dev>
In-Reply-To: <8212@nixpkgs.nixlore.dev>
References: <8212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8212/commits/380c7d1f721b7d5dbb9647906ef318cdcd5d319f
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sstp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/sstp/default.nix b/pkgs/tools/networking/sstp/default.nix
index 52ca9ad494fb..ed28db45f100 100644
--- a/pkgs/tools/networking/sstp/default.nix
+++ b/pkgs/tools/networking/sstp/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "sstp-client-${version}";
-  version = "1.0.9";
+  version = "1.0.10";
 
   src = fetchurl {
     url = "mirror://sourceforge/sstp-client/sstp-client/${version}/sstp-client-${version}.tar.gz";
-    sha256 = "0kpwywbavmlgid07rk8ff0bxp75bnfa1nc28w4j0pkxjhmja5n6k";
+    sha256 = "096lw3a881hjqnffms3bl077pjyq77870kjaf83chhjcakc8942z";
   };
 
   patchPhase =
