From: "Ryan Scheel" <Ryan.havvy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Doc dontDisableStatic variable to configure stage
Date: Tue, 05 May 2015 19:46:46 +0000
Message-ID: <7711.patch.df7b5b4ecbab@nixpkgs.nixlore.dev>
In-Reply-To: <7711@nixpkgs.nixlore.dev>
References: <7711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7711/commits/df7b5b4ecbab8c1675672374371076cd7de721f8
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index fa3a7ef056e6..d3042710f188 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -546,6 +546,15 @@ script) if it exists.</para>
     such.</para></footnote>.  If this is undesirable, set this
     variable to a non-empty value.</para></listitem>
   </varlistentry>
+  
+  <varlistentry>
+    <term><varname>dontDisableStatic</varname></term>
+    <listitem><para>By default, when the configure script has
+    <option>--enable-static</option>, the option
+    <option>--disable-static</option> is added to the configure flags.</para>
+    <para></para>If this is undesirable, set this variable to a non-empty
+    value.</para></listitem>
+  </varlistentry>
 
   <varlistentry>
     <term><varname>preConfigure</varname></term>
