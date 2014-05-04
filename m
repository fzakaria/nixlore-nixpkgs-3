From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Changed URL to upstream, as the old URL was dead
Date: Sun, 04 May 2014 18:11:37 +0000
Message-ID: <2500.patch.5f025b650580@nixpkgs.nixlore.dev>
In-Reply-To: <2500@nixpkgs.nixlore.dev>
References: <2500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2500/commits/5f025b65058057dccd3df8b27a7eed5e8038afde
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openldap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index c8e8ff352773..c9da441705c8 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   name = "openldap-2.4.39";
 
   src = fetchurl {
-    url = "ftp://ftp.nl.uu.net/pub/unix/db/openldap/openldap-release/${name}.tgz";
+    url = "http://www.openldap.org/software/download/OpenLDAP/openldap-release/${name}.tgz";
     sha256 = "19zq9dc7dl03wmqd11fbsdii1npyq1vlicl3nxbfygqh8xrwhrw2";
   };
 
