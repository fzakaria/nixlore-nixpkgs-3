From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscrypt-proxy: bump to version 1.4.3
Date: Fri, 06 Feb 2015 08:12:14 +0000
Message-ID: <6197.patch.681f373fb710@nixpkgs.nixlore.dev>
In-Reply-To: <6197@nixpkgs.nixlore.dev>
References: <6197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6197/commits/681f373fb710164997ba7d50efc327354eca2f72
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dnscrypt-proxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/dnscrypt-proxy/default.nix b/pkgs/tools/networking/dnscrypt-proxy/default.nix
index 50c8dae902cf..818c764b1be0 100644
--- a/pkgs/tools/networking/dnscrypt-proxy/default.nix
+++ b/pkgs/tools/networking/dnscrypt-proxy/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, libsodium }:
 
 stdenv.mkDerivation rec {
-  name = "dnscrypt-proxy-1.4.1";
+  name = "dnscrypt-proxy-1.4.3";
 
   src = fetchurl {
     url = "http://download.dnscrypt.org/dnscrypt-proxy/${name}.tar.bz2";
-    sha256 = "00cf5c520c8a5a71ad4916b33aa0c8f9f55434039304f4ba10d7fffc620563f8";
+    sha256 = "0cij80ryxnikpmm6s79c2fqg6bdiz1wdy50xrnd7w954vw9mhr0b";
   };
 
   buildInputs = [ libsodium ];
