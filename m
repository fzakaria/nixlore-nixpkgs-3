From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manual: typo fixes
Date: Fri, 20 Nov 2015 09:58:07 +0000
Message-ID: <11164.patch.d46a1cc3f61e@nixpkgs.nixlore.dev>
In-Reply-To: <11164@nixpkgs.nixlore.dev>
References: <11164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11164/commits/d46a1cc3f61ebc3362a238aec512f13ce806faa3
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/language-support.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/language-support.xml b/doc/language-support.xml
index 48b9209b0ad0..0a0e24e9abfd 100644
--- a/doc/language-support.xml
+++ b/doc/language-support.xml
@@ -741,7 +741,7 @@ the following arguments are of special significance to the function:
     </para>
     <para>
       In this example only <literal>code.google.com/p/go.net/ipv4</literal> and
-      <literal>code.google.com/p/go.net/ipv4</literal> will be built.
+      <literal>code.google.com/p/go.net/ipv6</literal> will be built.
     </para>
   </callout>
 
@@ -764,7 +764,7 @@ the following arguments are of special significance to the function:
     <para>
       <varname>propagatedBuildInputs</varname> is where the dependencies of a Go library are
       listed. Only libraries should list <varname>propagatedBuildInputs</varname>. If a standalone
-      program is being build instead, use <varname>buildInputs</varname>. If a library's tests require
+      program is being built instead, use <varname>buildInputs</varname>. If a library's tests require
       additional dependencies that are not propagated, they should be listed in <varname>buildInputs</varname>.
     </para>
   </callout>
