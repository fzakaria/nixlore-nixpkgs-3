From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coursier: 1.0.1 -> 1.0.2
Date: Thu, 08 Mar 2018 09:04:09 +0000
Message-ID: <36503.patch.1e61a2317114@nixpkgs.nixlore.dev>
In-Reply-To: <36503@nixpkgs.nixlore.dev>
References: <36503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36503/commits/1e61a231711450cd18ffdd821ddf0d9713eaa056
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- Warning: no binary found that responded to help or version flags. (This warning appears even if the package isn't expected to have binaries.)
- found 1.0.2 with grep in /nix/store/3a4p6ixcs947hb9x2p6v8g53p3z9jymb-coursier-1.0.2
- found 1.0.2 in filename of file in /nix/store/3a4p6ixcs947hb9x2p6v8g53p3z9jymb-coursier-1.0.2
---
 pkgs/development/tools/coursier/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/coursier/default.nix b/pkgs/development/tools/coursier/default.nix
index e3c8d7ed014d..326b7c3e4554 100644
--- a/pkgs/development/tools/coursier/default.nix
+++ b/pkgs/development/tools/coursier/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "coursier-${version}";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchurl {
     url = "https://github.com/coursier/coursier/raw/v${version}/coursier";
-    sha256 = "1rn1vb33zfl9iy80fhqvi9ykdjxz029nah5yfr5xixcx9al0bai3";
+    sha256 = "0zjda6h4b79swn479r82xq0j67cfxnz9j6ng2zql675r6bqlaad9";
   };
 
   nativeBuildInputs = [ makeWrapper ];
