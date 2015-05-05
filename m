From: "Ryan Scheel (Havvy)" <ryan.havvy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Docs: non-empty value -> true
Date: Tue, 05 May 2015 20:13:28 +0000
Message-ID: <7713.patch.0b94774479c7@nixpkgs.nixlore.dev>
In-Reply-To: <7713@nixpkgs.nixlore.dev>
References: <7713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7713/commits/0b94774479c7a92d0348f8920b8c3946f23b3bd0
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index d3042710f188..a03b3716a87b 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -513,8 +513,8 @@ script) if it exists.</para>
     <term><varname>dontAddPrefix</varname></term>
     <listitem><para>By default, the flag
     <literal>--prefix=$prefix</literal> is added to the configure
-    flags.  If this is undesirable, set this variable to a non-empty
-    value.</para></listitem>
+    flags.  If this is undesirable, set this variable to
+    true.</para></listitem>
   </varlistentry>
 
   <varlistentry>
@@ -530,8 +530,7 @@ script) if it exists.</para>
     <listitem><para>By default, the flag
     <literal>--disable-dependency-tracking</literal> is added to the
     configure flags to speed up Automake-based builds.  If this is
-    undesirable, set this variable to a non-empty
-    value.</para></listitem>
+    undesirable, set this variable to true.</para></listitem>
   </varlistentry>
 
   <varlistentry>
@@ -544,7 +543,7 @@ script) if it exists.</para>
     variables in the Libtool script to prevent Libtool from using
     libraries in <filename>/usr/lib</filename> and
     such.</para></footnote>.  If this is undesirable, set this
-    variable to a non-empty value.</para></listitem>
+    variable to true.</para></listitem>
   </varlistentry>
   
   <varlistentry>
@@ -552,8 +551,8 @@ script) if it exists.</para>
     <listitem><para>By default, when the configure script has
     <option>--enable-static</option>, the option
     <option>--disable-static</option> is added to the configure flags.</para>
-    <para></para>If this is undesirable, set this variable to a non-empty
-    value.</para></listitem>
+    <para></para>If this is undesirable, set this variable to
+    true.</para></listitem>
   </varlistentry>
 
   <varlistentry>
