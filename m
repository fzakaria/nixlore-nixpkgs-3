From: =?utf-8?q?Niklas_Th=C3=B6rne?= <notrupertthorne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Apparently, Apache 2 license needs to be a string
Date: Sat, 27 Oct 2018 13:58:49 +0000
Message-ID: <49264.patch.54543575f9b5@nixpkgs.nixlore.dev>
In-Reply-To: <49264@nixpkgs.nixlore.dev>
References: <49264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49264/commits/54543575f9b52a6cf6c5a3bf5c714d99a5dd4663
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cppclean/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/cppclean/default.nix b/pkgs/development/tools/cppclean/default.nix
index 9f986803d716..855a4df56505 100644
--- a/pkgs/development/tools/cppclean/default.nix
+++ b/pkgs/development/tools/cppclean/default.nix
@@ -24,7 +24,7 @@ buildPythonApplication rec {
   meta = with stdenv.lib; {
     description = "Finds problems in C++ source that slow development of large code bases";
     homepage    = https://github.com/myint/cppclean;
-    license     = licenses.Apache-2.0;
+    license     = "Apache-2.0";
     maintainers = with maintainers; [ nthorne ];
     platforms   = platforms.linux;
   };
