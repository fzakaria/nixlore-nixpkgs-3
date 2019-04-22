From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libsForQt5.qca-qt5: 2.1.3 -> 2.2.0, fix url
Date: Mon, 22 Apr 2019 20:05:44 +0000
Message-ID: <60043.patch.2c7d5f6d8d45@nixpkgs.nixlore.dev>
In-Reply-To: <60043@nixpkgs.nixlore.dev>
References: <60043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60043/commits/2c7d5f6d8d452352c317c62660a139442b6ded3a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qca-qt5/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qca-qt5/default.nix b/pkgs/development/libraries/qca-qt5/default.nix
index 3c4868495dc7..3ad07b3c95fc 100644
--- a/pkgs/development/libraries/qca-qt5/default.nix
+++ b/pkgs/development/libraries/qca-qt5/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "qca-qt5";
-  version = "2.1.3";
+  version = "2.2.0";
 
   src = fetchurl {
-    url = "http://download.kde.org/stable/qca/${version}/src/qca-${version}.tar.xz";
-    sha256 = "0lz3n652z208daxypdcxiybl0a9fnn6ida0q7fh5f42269mdhgq0";
+    url = "http://download.kde.org/stable/qca/${version}/qca-${version}.tar.xz";
+    sha256 = "12iijbsvwwj3ph6r2cls9ml8vmhw5w72m6fp3fnck6c0hlk9hirv";
   };
 
   buildInputs = [ openssl qtbase ];
