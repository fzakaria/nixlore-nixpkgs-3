From: "Matthijs Steen" <emailmatthijs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basex: 7.8.2 -> 8.3.1
Date: Fri, 27 Nov 2015 20:44:12 +0000
Message-ID: <11310.patch.e57a402831c5@nixpkgs.nixlore.dev>
In-Reply-To: <11310@nixpkgs.nixlore.dev>
References: <11310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11310/commits/e57a402831c5fcd9f389fcecda2be0a57ffe414a
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/xml/basex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/xml/basex/default.nix b/pkgs/tools/text/xml/basex/default.nix
index c67444838b24..e2b59bdb115a 100644
--- a/pkgs/tools/text/xml/basex/default.nix
+++ b/pkgs/tools/text/xml/basex/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, unzip, jre, coreutils, makeDesktopItem }:
 
 stdenv.mkDerivation rec {
-  name = "basex-7.8.2";
+  name = "basex-8.3.1";
 
   src = fetchurl {
-    url = "http://files.basex.org/releases/7.8.2/BaseX782.zip";
-    sha256 = "0i9h7fsvn8cy1g44f23iyqndwamvx4kvyc4y3i00j15qm6qd2kbm";
+    url = "http://files.basex.org/releases/8.3.1/BaseX831.zip";
+    sha256 = "08ba0qvfaa1560hy0nsiq9y6slgdj46j9rdssigf2vvkc5ngkgg0";
   };
 
   buildInputs = [ unzip jre ];
