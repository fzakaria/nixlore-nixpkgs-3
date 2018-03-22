From: "dbornside" <dan.bornside@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libesmtp: actually correct license
Date: Thu, 22 Mar 2018 23:34:01 +0000
Message-ID: <37674.patch.aab5e4becb4b@nixpkgs.nixlore.dev>
In-Reply-To: <37674@nixpkgs.nixlore.dev>
References: <37674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37674/commits/aab5e4becb4b62c0dde544a46dc02bebd3a039cd
X-GitHub-Login: danbornside
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libesmtp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libesmtp/default.nix b/pkgs/development/libraries/libesmtp/default.nix
index 49e202f28444..980cee2e6879 100644
--- a/pkgs/development/libraries/libesmtp/default.nix
+++ b/pkgs/development/libraries/libesmtp/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = http://brianstafford.info/libesmtp/index.html;
     description = "A Library for Posting Electronic Mail";
-    license = licenses.gpl3;
+    license = licenses.lgpl21;
   };
 }
 
