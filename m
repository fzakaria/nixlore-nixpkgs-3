From: "dbornside" <dan.bornside@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libesmtp: add metadata
Date: Thu, 22 Mar 2018 23:33:59 +0000
Message-ID: <37674.patch.db5350092a1e@nixpkgs.nixlore.dev>
In-Reply-To: <37674@nixpkgs.nixlore.dev>
References: <37674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37674/commits/db5350092a1ecfd72e991ce06cc223af481069d2
X-GitHub-Login: danbornside
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libesmtp/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/libesmtp/default.nix b/pkgs/development/libraries/libesmtp/default.nix
index 0ddd79004945..a5db1525137b 100644
--- a/pkgs/development/libraries/libesmtp/default.nix
+++ b/pkgs/development/libraries/libesmtp/default.nix
@@ -8,5 +8,11 @@ stdenv.mkDerivation rec {
     url = "http://brianstafford.info/libesmtp/libesmtp-1.0.6.tar.bz2";
     sha256 = "02zbniyz7qys1jmx3ghx21kxmns1wc3hmv80gp7ag7yra9f1m9nh";
   };
+
+  meta = {
+    homepage = http://brianstafford.info/libesmtp/index.html;
+    description = "A Library for Posting Electronic Mail";
+    licenses = stdenv.licenses.lgpl3Plus;
+  };
 }
 
