From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Fix typo
Date: Thu, 25 Jun 2015 01:03:21 +0000
Message-ID: <8494.patch.d28ccbdb4d69@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494/commits/d28ccbdb4d694cfb566c60bba041c148179d62d7
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 05564545cc1d..1f3312d9817c 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -101,7 +101,7 @@ composableDerivation.composableDerivation {} ( fixed : let inherit (fixed.fixed)
     };
 
     mysqli = {
-      configureFlags = ["--with-mysqli=${libmysqld.dev}/bin/mysql_config"];
+      configureFlags = ["--with-mysqli=${libmysql.dev}/bin/mysql_config"];
       buildInputs = [ libmysql ];
     };
 
