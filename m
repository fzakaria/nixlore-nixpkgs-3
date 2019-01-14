From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fs: 2.1.2 -> 2.2.1
Date: Mon, 14 Jan 2019 22:47:03 +0000
Message-ID: <53969.patch.ea02e0e70968@nixpkgs.nixlore.dev>
In-Reply-To: <53969@nixpkgs.nixlore.dev>
References: <53969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53969/commits/ea02e0e70968c0b5daae87f07e71a65e7d42a8df
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index 5b120c6af37c..04a6aad8f02d 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -18,11 +18,11 @@
 
 buildPythonPackage rec {
   pname = "fs";
-  version = "2.1.2";
+  version = "2.2.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "6f7e36b6381f353339957784a67bd9d440482b7eaeaff7b1f97249ceb7223f63";
+    sha256 = "2581685468e0e492466170235e1bcda5ed4359c69607c83935afee7d4945ad2d";
   };
 
   buildInputs = [ pkgs.glibcLocales ];
