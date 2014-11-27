From: "Ryan Newton" <rrnewton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskell-hsbencher: update to 1.20.0.3
Date: Thu, 27 Nov 2014 15:33:41 +0000
Message-ID: <5156.patch.055eeb6c514c@nixpkgs.nixlore.dev>
In-Reply-To: <5156@nixpkgs.nixlore.dev>
References: <5156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5156/commits/055eeb6c514c967a79513e06747820987d2b6afd
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/hsbencher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/hsbencher/default.nix b/pkgs/development/libraries/haskell/hsbencher/default.nix
index 6103fc9cddfe..0786aa18b3c3 100644
--- a/pkgs/development/libraries/haskell/hsbencher/default.nix
+++ b/pkgs/development/libraries/haskell/hsbencher/default.nix
@@ -7,8 +7,8 @@
 
 cabal.mkDerivation (self: {
   pname = "hsbencher";
-  version = "1.20.0.2";
-  sha256 = "1ydx70ik48s9fsn51snpl4aq7imfwgqmfin46sqpz0xlcyxs040z";
+  version = "1.20.0.3";
+  sha256 = "1qnj4zhq6j4cvnxcparm2xr9qc6l9q7j72h4dr5jz04lz8c2fkcl";
   buildDepends = [
     async dataDefault filepath GenericPretty ioStreams mtl random time
   ];
