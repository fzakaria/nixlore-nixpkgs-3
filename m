From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] doc/haskell: fix typos (close #9561)
Date: Thu, 28 May 2015 18:02:01 +0000
Message-ID: <8043.patch.8c6d4588f780@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/8c6d4588f780b04df0dfb7ba7a535199e96bb828
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 23a00d212f91288ee34b0b403f8aa9bd933ac092)
---
 doc/haskell-users-guide.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/haskell-users-guide.xml b/doc/haskell-users-guide.xml
index 501e2de8c8da..c3d4ae8fb51a 100644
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
@@ -818,7 +818,7 @@ export NIX_CFLAGS_LINK=&quot;-L/usr/lib&quot;
           <para>
             <link xlink:href="http://lists.science.uu.nl/pipermail/nix-dev/2015-April/016912.html">Part
             3</link> describes the infrastructure that keeps the
-            Haskell package set in Nixpkgs uptodate.
+            Haskell package set in Nixpkgs up-to-date.
           </para>
         </listitem>
       </itemizedlist>
