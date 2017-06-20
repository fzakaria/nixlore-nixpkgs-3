From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statifier: 1.7.3 -> 1.7.4
Date: Tue, 20 Jun 2017 23:13:44 +0000
Message-ID: <26734.patch.2fe0cd548cc1@nixpkgs.nixlore.dev>
In-Reply-To: <26734@nixpkgs.nixlore.dev>
References: <26734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26734/commits/2fe0cd548cc184dd7ebaccc09c6e1069cb4b1b04
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/statifier/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/statifier/default.nix b/pkgs/os-specific/linux/statifier/default.nix
index f666ac3e1351..3cb9179f535c 100644
--- a/pkgs/os-specific/linux/statifier/default.nix
+++ b/pkgs/os-specific/linux/statifier/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, gcc_multi, glibc_multi }:
 
-let version = "1.7.3"; in
+let version = "1.7.4"; in
 stdenv.mkDerivation {
   name = "statifier-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/statifier/statifier-${version}.tar.gz";
-    sha256 = "0jc67kq3clkdwvahpr2bjp2zix4j7z7z8b7bcn1b3g3sybh1cbd6";
+    sha256 = "03lzkla6knjhh186b43cac410x2fmhi28pkmzb3d211n3zp5i9y8";
   };
 
   buildInputs = [ gcc_multi glibc_multi ];
