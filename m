From: "Andrey Arapov" <arno@nixaid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherrytree: update to 0.35.7
Date: Mon, 23 Feb 2015 14:28:59 +0000
Message-ID: <6537.patch.32a5c4012094@nixpkgs.nixlore.dev>
In-Reply-To: <6537@nixpkgs.nixlore.dev>
References: <6537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6537/commits/32a5c40120940d4b843127b5dd41be2da1b30f30
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cherrytree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/cherrytree/default.nix b/pkgs/applications/misc/cherrytree/default.nix
index 0950817c7888..fa5ae99f4fb5 100644
--- a/pkgs/applications/misc/cherrytree/default.nix
+++ b/pkgs/applications/misc/cherrytree/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, python, pythonPackages, gettext, pygtksourceview, sqlite }:
 
 stdenv.mkDerivation rec {
-  name = "cherrytree-0.35.6";
+  name = "cherrytree-0.35.7";
 
   src = fetchurl {
     url = "http://www.giuspen.com/software/${name}.tar.xz";
-    sha256 = "1nfrnnwaxb07jf5c3id8zimr3q3rbhvzjlmpb99d41d7hqrd2bxj";
+    sha256 = "03p3bx7skc361rmh0axhm0fa0inmxv4bpa9l566wskb3zq4sy4g3";
   };
 
   propagatedBuildInputs = [ pythonPackages.sqlite3 ];
