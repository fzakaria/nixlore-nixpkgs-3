From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] lispPackages.command-line-arguments: git-20141113 -> git-20151120
Date: Sat, 24 Sep 2016 00:36:59 +0000
Message-ID: <18907.patch.46027a5f57a8@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/46027a5f57a876a791fa10c47a49e65c0200aa2f
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/lisp-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
index abadf07a574a..6887c8ff60da 100644
--- a/pkgs/development/lisp-modules/lisp-packages.nix
+++ b/pkgs/development/lisp-modules/lisp-packages.nix
@@ -344,14 +344,14 @@ let lispPackages = rec {
 
   command-line-arguments = buildLispPackage rec {
     baseName = "command-line-arguments";
-    version = "git-20141113";
+    version = "git-20151120";
     description = "Small library to deal with command-line arguments";
     deps = [];
     # Source type: git
     src = pkgs.fetchgit {
       url = ''http://common-lisp.net/project/qitab/git/command-line-arguments.git'';
-      sha256 = "1jgx8k706wz2qjdnqnralvnhwlzxd0nx22r6rncgs2kw7p4wll9d";
-      rev = ''121f303bbef9c9cdf37a7a12d8adb1ad4be5a6ae'';
+      sha256 = "0qx33j0bq8dshiyyv8rjwd0zvhqhqx5gby6xrghfy8ylcwf11r5j";
+      rev = ''003bdbc05e2816e43293530f58efb529e9e89a20'';
     };
   };
 
