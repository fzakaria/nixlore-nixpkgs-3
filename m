From: "Shawn Warren" <shawn.warren@rackspace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocd-server: 16.6.0-3590 -> 16.7.0-3819
Date: Wed, 10 Aug 2016 18:07:18 +0000
Message-ID: <17637.patch.c671fc6dd003@nixpkgs.nixlore.dev>
In-Reply-To: <17637@nixpkgs.nixlore.dev>
References: <17637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17637/commits/c671fc6dd003b93fc25dbd988c4c9debeb85c9f1
X-GitHub-Login: swarren83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump gocd-server version and update sha256 checksum.
---
 .../tools/continuous-integration/gocd-server/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/gocd-server/default.nix b/pkgs/development/tools/continuous-integration/gocd-server/default.nix
index d08d72c394ec..474bcba6c712 100644
--- a/pkgs/development/tools/continuous-integration/gocd-server/default.nix
+++ b/pkgs/development/tools/continuous-integration/gocd-server/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   name = "gocd-server-${version}-${rev}";
-  version = "16.6.0";
-  rev = "3590";
+  version = "16.7.0";
+  rev = "3819";
 
   src = fetchurl {
     url = "https://download.go.cd/binaries/${version}-${rev}/generic/go-server-${version}-${rev}.zip";
-    sha256 = "6e737c8b419544deb5089e9a2540892a6faec73c962ee7c4e526a799056acca1";
+    sha256 = "3fae89741726eac69adab8dd64cd18918343188eeb43496e88d4f3abbe0998ad";
   };
 
   meta = with stdenv.lib; {
