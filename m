From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite3_analyzer: 3.20.0 -> 3.20.1
Date: Tue, 24 Oct 2017 16:07:24 +0000
Message-ID: <30768.patch.7b810bb05fd9@nixpkgs.nixlore.dev>
In-Reply-To: <30768@nixpkgs.nixlore.dev>
References: <30768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30768/commits/7b810bb05fd94a58095eaa704abae4cd7c659d08
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/sqlite3_analyzer.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/sqlite3_analyzer.nix b/pkgs/development/libraries/sqlite/sqlite3_analyzer.nix
index f6a96df3eb61..d971587ee6ee 100644
--- a/pkgs/development/libraries/sqlite/sqlite3_analyzer.nix
+++ b/pkgs/development/libraries/sqlite/sqlite3_analyzer.nix
@@ -1,11 +1,11 @@
 { lib, stdenv, fetchurl, unzip, tcl }:
 
 stdenv.mkDerivation {
-  name = "sqlite3_analyzer-3.20.0";
+  name = "sqlite3_analyzer-3.20.1";
 
   src = fetchurl {
-    url = "https://www.sqlite.org/2017/sqlite-src-3200000.zip";
-    sha256 = "1vjbc5i95wildrdfzalrsgai1ziz4m4gbah4wm8qc4jxm1vqwdab";
+    url = "https://www.sqlite.org/2017/sqlite-src-3200100.zip";
+    sha256 = "0aicmapa99141hjncyxwg66ndhr16nwpbqy27x79fg1ikzhwlnv6";
   };
 
   nativeBuildInputs = [ unzip ];
