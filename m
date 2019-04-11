From: "Nathaniel Hill" <nata@goguna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] now-cli: 15.0.3 -> 15.0.4
Date: Thu, 11 Apr 2019 17:17:57 +0000
Message-ID: <59324.patch.987e884a55f2@nixpkgs.nixlore.dev>
In-Reply-To: <59324@nixpkgs.nixlore.dev>
References: <59324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59324/commits/987e884a55f28cba6eb85ef6ad3dcc0137fa432d
X-GitHub-Login: NathanielHill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/now-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/now-cli/default.nix b/pkgs/development/web/now-cli/default.nix
index ab2ff35cd51a..a0e8b814d8ed 100644
--- a/pkgs/development/web/now-cli/default.nix
+++ b/pkgs/development/web/now-cli/default.nix
@@ -1,12 +1,12 @@
 { stdenv, lib, fetchurl }:
 stdenv.mkDerivation rec {
   name = "now-cli-${version}";
-  version = "15.0.3";
+  version = "15.0.4";
 
   # TODO: switch to building from source, if possible
   src = fetchurl {
     url = "https://github.com/zeit/now-cli/releases/download/${version}/now-linux.gz";
-    sha256 = "db9e0ca18513bc407c59945deaa64006acf03dd6007879f0594a38b56153a7c2";
+    sha256 = "7d8fedccce402b3572834cb13a63b343ac2df9e6ad120937289ee88ce6e48d4c";
   };
 
   sourceRoot = ".";
