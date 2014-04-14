From: "Ramakrishnan Muthukrishnan" <vu3rdd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: quick-start.xml -- fix a typo in the link.
Date: Mon, 14 Apr 2014 06:00:38 +0000
Message-ID: <2249.patch.58b58903ba2f@nixpkgs.nixlore.dev>
In-Reply-To: <2249@nixpkgs.nixlore.dev>
References: <2249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2249/commits/58b58903ba2f4f10aae4b29a1fb8625ca6fb5563
X-GitHub-Login: vu3rdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chapter 2, gmp 5.1.1.nix url and filename has changed in the repo
to 5.1.x.nix.
---
 doc/quick-start.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/quick-start.xml b/doc/quick-start.xml
index 35983f0b114a..49c674052b95 100644
--- a/doc/quick-start.xml
+++ b/doc/quick-start.xml
@@ -71,7 +71,7 @@ $ git add pkgs/development/libraries/libfoo/default.nix</screen>
 
         <listitem>
           <para>GNU Multiple Precision arithmetic library (GMP): <link
-          xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gmp/5.1.1.nix"><filename>pkgs/development/libraries/gmp/5.1.1.nix</filename></link>.
+          xlink:href="https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gmp/5.1.x.nix"><filename>pkgs/development/libraries/gmp/5.1.x.nix</filename></link>.
           Also done by the generic builder, but has a dependency on
           <varname>m4</varname>.</para>
         </listitem>
