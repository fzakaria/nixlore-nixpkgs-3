From: "Benjamin Staffin" <ben@folsomlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: update to 1.5.11
Date: Wed, 18 Feb 2015 04:00:33 +0000
Message-ID: <6417.patch.2efd1a47004e@nixpkgs.nixlore.dev>
In-Reply-To: <6417@nixpkgs.nixlore.dev>
References: <6417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6417/commits/2efd1a47004eb4ea63cd963151c1d209a0ae96a0
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: I6f5d8d62084da89c22e99df2a99b4608ba95f874
---
 pkgs/tools/networking/haproxy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
index 5a634ffec669..58e238c3c025 100644
--- a/pkgs/tools/networking/haproxy/default.nix
+++ b/pkgs/tools/networking/haproxy/default.nix
@@ -1,12 +1,12 @@
 { stdenv, pkgs, fetchurl }:
 
 stdenv.mkDerivation rec {
-  version = "1.4.25";
+  version = "1.5.11";
   name = "haproxy-${version}";
 
   src = fetchurl {
-    url = "http://haproxy.1wt.eu/download/1.4/src/${name}.tar.gz";
-    sha256 = "0qnvj6kbnrrc69nsp2dn5iv2z79adzkcgqssnk30iwvvwg0qwh44";
+    url = "http://haproxy.1wt.eu/download/1.5/src/${name}.tar.gz";
+    sha256 = "1gwkyy06c8bw5vcjv82hai554zrd415jjsb1iafg01c4k1ia8nlb";
   };
 
   buildInputs = [ ];
