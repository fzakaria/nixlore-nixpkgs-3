From: "Alexey Uimanov" <s9gf4ult@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/editors/qxmledit/default.nix
Date: Sun, 22 Mar 2020 16:54:01 +0000
Message-ID: <83152.patch.354508b0c5be@nixpkgs.nixlore.dev>
In-Reply-To: <83152@nixpkgs.nixlore.dev>
References: <83152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83152/commits/354508b0c5be4b269538672119283c6e5df8398a
X-GitHub-Login: s9gf4ult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Thomas Tuegel <ttuegel@mailbox.org>
---
 pkgs/applications/editors/qxmledit/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/qxmledit/default.nix b/pkgs/applications/editors/qxmledit/default.nix
index 131c015d1c15..9e9766f04e83 100644
--- a/pkgs/applications/editors/qxmledit/default.nix
+++ b/pkgs/applications/editors/qxmledit/default.nix
@@ -11,13 +11,13 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "doc" ] ;
 
   preConfigure = ''
-export QXMLEDIT_INST_DATA_DIR="$out/share/data"
-export QXMLEDIT_INST_TRANSLATIONS_DIR="$out/share/i18n"
-export QXMLEDIT_INST_INCLUDE_DIR="$out/include"
-export QXMLEDIT_INST_DIR="$out/bin"
-export QXMLEDIT_INST_LIB_DIR="$out/lib"
-export QXMLEDIT_INST_DOC_DIR="$doc"
-'';
+    export QXMLEDIT_INST_DATA_DIR="$out/share/data"
+    export QXMLEDIT_INST_TRANSLATIONS_DIR="$out/share/i18n"
+    export QXMLEDIT_INST_INCLUDE_DIR="$out/include"
+    export QXMLEDIT_INST_DIR="$out/bin"
+    export QXMLEDIT_INST_LIB_DIR="$out/lib"
+    export QXMLEDIT_INST_DOC_DIR="$doc"
+  '';
 
   meta = with stdenv.lib; {
     description = "Simple XML editor based on qt libraries" ;
