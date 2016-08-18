From: "Silvio Fricke" <silvio.fricke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tig: 2.1.1 -> 2.2
Date: Thu, 18 Aug 2016 14:27:15 +0000
Message-ID: <17824.patch.dc7c848e104e@nixpkgs.nixlore.dev>
In-Reply-To: <17824@nixpkgs.nixlore.dev>
References: <17824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17824/commits/dc7c848e104e119ab97f6c93e817d353e6b22e05
X-GitHub-Login: silvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Silvio Fricke <silvio.fricke@gmail.com>
---
 .../version-management/git-and-tools/tig/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/tig/default.nix b/pkgs/applications/version-management/git-and-tools/tig/default.nix
index 8320318c7084..f953bbad48ba 100644
--- a/pkgs/applications/version-management/git-and-tools/tig/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/tig/default.nix
@@ -3,11 +3,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "tig-2.1.1";
+  name = "tig-2.2";
 
   src = fetchurl {
     url = "http://jonas.nitro.dk/tig/releases/${name}.tar.gz";
-    sha256 = "0bw5wivswwh7vx897q8xc2cqgkqhdzk8gh6fnav2kf34sngigiah";
+    sha256 = "0k3m894vfkgkj7xbr0j6ph91351dl6id5f0hk2ksjp5lmg9i6llg";
   };
 
   buildInputs = [ ncurses asciidoc xmlto docbook_xsl readline git makeWrapper ]
