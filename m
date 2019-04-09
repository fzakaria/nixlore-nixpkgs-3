From: "Nathaniel Hill" <nata@goguna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] now-cli: 14.0.3 -> 15.0.3
Date: Tue, 09 Apr 2019 17:50:09 +0000
Message-ID: <59221.patch.86986acabd3f@nixpkgs.nixlore.dev>
In-Reply-To: <59221@nixpkgs.nixlore.dev>
References: <59221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59221/commits/86986acabd3f549176ec14db3ef4ce6bd74bcadd
X-GitHub-Login: NathanielHill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/now-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/now-cli/default.nix b/pkgs/development/web/now-cli/default.nix
index 0358f7b8b76e..ab2ff35cd51a 100644
--- a/pkgs/development/web/now-cli/default.nix
+++ b/pkgs/development/web/now-cli/default.nix
@@ -1,12 +1,12 @@
 { stdenv, lib, fetchurl }:
 stdenv.mkDerivation rec {
   name = "now-cli-${version}";
-  version = "14.0.3";
+  version = "15.0.3";
 
   # TODO: switch to building from source, if possible
   src = fetchurl {
     url = "https://github.com/zeit/now-cli/releases/download/${version}/now-linux.gz";
-    sha256 = "0nnwaj3iik8anx7xd5mzbrgq5g5ng8gqmhxyyfgkmawsg34bk6nj";
+    sha256 = "db9e0ca18513bc407c59945deaa64006acf03dd6007879f0594a38b56153a7c2";
   };
 
   sourceRoot = ".";
