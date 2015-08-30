From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed typo in doc.
Date: Sun, 30 Aug 2015 15:39:10 +0000
Message-ID: <9561.patch.b61b8f220480@nixpkgs.nixlore.dev>
In-Reply-To: <9561@nixpkgs.nixlore.dev>
References: <9561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9561/commits/b61b8f2204801879cf95e269161bb228da9fca03
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/haskell-users-guide.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/haskell-users-guide.xml b/doc/haskell-users-guide.xml
index 35eac42e0cfb..803efbab695a 100644
--- a/doc/haskell-users-guide.xml
+++ b/doc/haskell-users-guide.xml
@@ -95,7 +95,7 @@ $ nix-env -qaP coreutils
 nixos.coreutils  coreutils-8.23
 </programlisting>
   <para>
-    If your system responds like that (most NixOS installatios will),
+    If your system responds like that (most NixOS installations will),
     then the attribute path to <literal>haskellPackages</literal> is
     <literal>nixos.haskellPackages</literal>. Thus, if you want to
     use <literal>nix-env</literal> without giving an explicit
@@ -812,7 +812,7 @@ export NIX_CFLAGS_LINK=&quot;-L/usr/lib&quot;
           <para>
             <link xlink:href="http://lists.science.uu.nl/pipermail/nix-dev/2015-April/016912.html">Part
             3</link> describes the infrastructure that keeps the
-            Haskell package set in Nixpkgs uptodate.
+            Haskell package set in Nixpkgs up-to-date.
           </para>
         </listitem>
       </itemizedlist>
