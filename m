From: "cw" <cw@polycular.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.hex: 0.17.1 -> 0.19.0
Date: Wed, 13 Feb 2019 15:54:39 +0000
Message-ID: <55712.patch.d2d5c16e1cc6@nixpkgs.nixlore.dev>
In-Reply-To: <55712@nixpkgs.nixlore.dev>
References: <55712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55712/commits/d2d5c16e1cc611a8d147af572b8619708dfd665d
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/hex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index 7e91153bed51..2a4129d4d7e5 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -8,13 +8,13 @@ let
 
   pkg = self: stdenv.mkDerivation rec {
     pname = "hex";
-    version = "0.17.1";
+    version = "0.19.0";
 
     src = fetchFromGitHub {
         owner = "hexpm";
         repo = "hex";
         rev = "v${version}";
-        sha256 = "1s4asar1mcavzj3w37jcz243ka0z5jm0r42yws3h4aagawxxg02z";
+        sha256 = "0flzn0khs9vvphygghhcb2l67v1b4ya9zrjdm5sfznfp7n9g2pvb";
     };
 
     setupHook = writeText "setupHook.sh" ''
