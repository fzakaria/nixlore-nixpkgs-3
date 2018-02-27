From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frostwire: 6.4.5 -> 6.6.3
Date: Tue, 27 Feb 2018 03:07:56 +0000
Message-ID: <35714.patch.6b6319a9dc48@nixpkgs.nixlore.dev>
In-Reply-To: <35714@nixpkgs.nixlore.dev>
References: <35714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35714/commits/6b6319a9dc48f9671502315173005430e2a76d2a
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- found 6.6.3 with grep in /nix/store/l6k2351xlmxbpp4mvwva4zr696hkrmid-frostwire-6.6.3
- found 6.6.3 in filename of file in /nix/store/l6k2351xlmxbpp4mvwva4zr696hkrmid-frostwire-6.6.3

cc "@gavin"
---
 pkgs/applications/networking/p2p/frostwire/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/frostwire/default.nix b/pkgs/applications/networking/p2p/frostwire/default.nix
index 8a159f033aec..eff424e2bb12 100644
--- a/pkgs/applications/networking/p2p/frostwire/default.nix
+++ b/pkgs/applications/networking/p2p/frostwire/default.nix
@@ -3,12 +3,12 @@
 with stdenv.lib;
 
 stdenv.mkDerivation rec {
-  version = "6.4.5";
+  version = "6.6.3";
   name = "frostwire-${version}";
 
   src = fetchurl {
     url = "http://dl.frostwire.com/frostwire/${version}/frostwire-${version}.noarch.tar.gz";
-    sha256 = "01nq1vwkqdidmprlnz5d3c5412r6igv689barv64dmb9m6iqg53z";
+    sha256 = "0di1kfvdjglav5pm23gcggfn9qznk5viah55jggv4cb6h16vxc3p";
   };
 
   nativeBuildInputs = [ makeWrapper ];
