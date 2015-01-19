From: "Kris Jenkins" <krisajenkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Updating shake to the latest version.
Date: Mon, 19 Jan 2015 09:33:10 +0000
Message-ID: <5843.patch.cc49382d2628@nixpkgs.nixlore.dev>
In-Reply-To: <5843@nixpkgs.nixlore.dev>
References: <5843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5843/commits/cc49382d262858876ceb24d1d3bb5e54ac92d894
X-GitHub-Login: krisajenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/shake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/shake/default.nix b/pkgs/development/libraries/haskell/shake/default.nix
index 71a91cb6f13a..3ed0912b0f3c 100644
--- a/pkgs/development/libraries/haskell/shake/default.nix
+++ b/pkgs/development/libraries/haskell/shake/default.nix
@@ -5,8 +5,8 @@
 
 cabal.mkDerivation (self: {
   pname = "shake";
-  version = "0.14.2";
-  sha256 = "0wb4rvnkw6gag1jffv9z2by7y8gifp58pnw3n7dyc01yglbys72m";
+  version = "0.14.3";
+  sha256 = "1s5xm205k3pvndn21vd0y9mnggrm91psf64mw445r08xasi658vl";
   isLibrary = true;
   isExecutable = true;
   buildTools = [ gcc ];
