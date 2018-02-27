From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jquery-ui: 1.11.4 -> 1.12.1
Date: Tue, 27 Feb 2018 03:46:25 +0000
Message-ID: <35737.patch.6a56c0da7fb6@nixpkgs.nixlore.dev>
In-Reply-To: <35737@nixpkgs.nixlore.dev>
References: <35737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35737/commits/6a56c0da7fb61c132f6b3b20976579c7371d5ea3
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- found 1.12.1 with grep in /nix/store/1f1qwba6p4kvjj4gfxcdn0hj60bc1p4w-jquery-ui-1.12.1
- found 1.12.1 in filename of file in /nix/store/1f1qwba6p4kvjj4gfxcdn0hj60bc1p4w-jquery-ui-1.12.1
---
 pkgs/development/libraries/javascript/jquery-ui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/javascript/jquery-ui/default.nix b/pkgs/development/libraries/javascript/jquery-ui/default.nix
index e65107a3c2fb..d34517fb06b4 100644
--- a/pkgs/development/libraries/javascript/jquery-ui/default.nix
+++ b/pkgs/development/libraries/javascript/jquery-ui/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, unzip }:
 
 stdenv.mkDerivation rec {
-  name = "jquery-ui-1.11.4";
+  name = "jquery-ui-1.12.1";
 
   src = fetchurl {
     url = "http://jqueryui.com/resources/download/${name}.zip";
-    sha256 = "0ciyaj1acg08g8hpzqx6whayq206fvf4whksz2pjgxlv207lqgjh";
+    sha256 = "0kb21xf38diqgxcdi1z3s9ssq36pldvyqxy56hn6pcva6rs3c8zq";
   };
 
   buildInputs = [ unzip ];
