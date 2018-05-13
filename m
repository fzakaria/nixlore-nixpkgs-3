From: "Ben Creasy" <ben@bencreasy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput: 1.10.0 -> 1.10.6
Date: Sun, 13 May 2018 18:29:01 +0000
Message-ID: <40451.patch.1d4cedb86ab3@nixpkgs.nixlore.dev>
In-Reply-To: <40451@nixpkgs.nixlore.dev>
References: <40451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40451/commits/1d4cedb86ab3ac5c1ac6279d1f5b0e13126257b4
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UX improvements esp. for trackpoints and touchpads
---
 pkgs/development/libraries/libinput/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index 0e2458a38959..be150cb75cb1 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -16,11 +16,11 @@ in
 with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "libinput-${version}";
-  version = "1.10.0";
+  version = "1.10.6";
 
   src = fetchurl {
     url = "http://www.freedesktop.org/software/libinput/${name}.tar.xz";
-    sha256 = "0mrzsf0349d1g68lizkzxw7vaw459fl8xhl7v0s8njb31hp2riy2";
+    sha256 = "4207742c96980584112b19090413f2d390c6acaaf51c4aac1df9edbbcdfb9b39";
   };
 
   outputs = [ "out" "dev" ];
