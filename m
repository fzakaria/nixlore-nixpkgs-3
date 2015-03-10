From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] gpa: using mirror url.
Date: Tue, 10 Mar 2015 04:57:10 +0000
Message-ID: <6736.patch.bdc630e7e978@nixpkgs.nixlore.dev>
In-Reply-To: <6736@nixpkgs.nixlore.dev>
References: <6736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6736/commits/bdc630e7e97837aa4457c7da4562f9d22e21df87
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/gpa/default.nix b/pkgs/applications/misc/gpa/default.nix
index 707627ef8db4..3e737544d186 100644
--- a/pkgs/applications/misc/gpa/default.nix
+++ b/pkgs/applications/misc/gpa/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   name = "gpa-0.9.7";
 
   src = fetchurl {
-    url = "ftp://ftp.gnupg.org/gcrypt/gpa/${name}.tar.bz2";
+    url = "mirror://gnupg/gpa/${name}.tar.bz2";
     sha256 = "1r8pnvfw66b2m9lhajlarbxx9172c1gzripdij01bawgbrhwp33y";
   };
 
