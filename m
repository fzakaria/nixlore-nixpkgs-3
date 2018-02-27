From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpipeline: 1.4.1 -> 1.5.0
Date: Tue, 27 Feb 2018 04:57:57 +0000
Message-ID: <35795.patch.ec49803fc4f5@nixpkgs.nixlore.dev>
In-Reply-To: <35795@nixpkgs.nixlore.dev>
References: <35795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35795/commits/ec49803fc4f5d67f081ad292e50c80484c70f694
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- found 1.5.0 with grep in /nix/store/cd9sjdxaa1d5yrws4rrwr5sfmsbimmai-libpipeline-1.5.0
- found 1.5.0 in filename of file in /nix/store/cd9sjdxaa1d5yrws4rrwr5sfmsbimmai-libpipeline-1.5.0
---
 pkgs/development/libraries/libpipeline/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libpipeline/default.nix b/pkgs/development/libraries/libpipeline/default.nix
index 4da6a0b3cbc7..662927384195 100644
--- a/pkgs/development/libraries/libpipeline/default.nix
+++ b/pkgs/development/libraries/libpipeline/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl }:
  
 stdenv.mkDerivation rec {
-  name = "libpipeline-1.4.1";
+  name = "libpipeline-1.5.0";
   
   src = fetchurl {
     url = "mirror://savannah/libpipeline/${name}.tar.gz";
-    sha256 = "1vmrs4nvdsmb550bk10cankrd42ffczlibpsnafxpak306rdfins";
+    sha256 = "0avg525wvifcvjrwa6i1r6kvahmsswj0mpxrsxzzdzra9wpf2whd";
   };
 
   patches = stdenv.lib.optionals stdenv.isDarwin [ ./fix-on-osx.patch ];
