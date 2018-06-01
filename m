From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] doc: Fixes squishedtogether definitions.
Date: Fri, 01 Jun 2018 00:55:51 +0000
Message-ID: <41342.patch.6bf54191fb3a@nixpkgs.nixlore.dev>
In-Reply-To: <41342@nixpkgs.nixlore.dev>
References: <41342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41342/commits/6bf54191fb3a7328fa701e408419f29d7bc7ba79
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index f6180d5ca6a8..e7f52377e687 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -1863,7 +1863,7 @@ set debug-file-directory ~/.nix-profile/lib/debug
   <variablelist>
    <varlistentry xml:id='fun-makeWrapper'>
     <term>
-     <function>makeWrapper</function><replaceable>executable</replaceable><replaceable>wrapperfile</replaceable><replaceable>args</replaceable>
+     <function>makeWrapper</function> <replaceable>executable</replaceable> <replaceable>wrapperfile</replaceable> <replaceable>args</replaceable>
     </term>
     <listitem>
      <para>
@@ -1889,7 +1889,7 @@ makeWrapper $out/bin/foo $wrapperfile --prefix PATH : ${lib.makeBinPath [ hello
    </varlistentry>
    <varlistentry xml:id='fun-substitute'>
     <term>
-     <function>substitute</function><replaceable>infile</replaceable><replaceable>outfile</replaceable><replaceable>subs</replaceable>
+     <function>substitute</function> <replaceable>infile</replaceable> <replaceable>outfile</replaceable> <replaceable>subs</replaceable>
     </term>
     <listitem>
      <para>
@@ -1900,7 +1900,7 @@ makeWrapper $out/bin/foo $wrapperfile --prefix PATH : ${lib.makeBinPath [ hello
       <variablelist>
        <varlistentry>
         <term>
-         <option>--replace</option><replaceable>s1</replaceable><replaceable>s2</replaceable>
+         <option>--replace</option> <replaceable>s1</replaceable> <replaceable>s2</replaceable>
         </term>
         <listitem>
          <para>
@@ -1911,7 +1911,7 @@ makeWrapper $out/bin/foo $wrapperfile --prefix PATH : ${lib.makeBinPath [ hello
        </varlistentry>
        <varlistentry>
         <term>
-         <option>--subst-var</option><replaceable>varName</replaceable>
+         <option>--subst-var</option> <replaceable>varName</replaceable>
         </term>
         <listitem>
          <para>
@@ -1927,7 +1927,7 @@ makeWrapper $out/bin/foo $wrapperfile --prefix PATH : ${lib.makeBinPath [ hello
        </varlistentry>
        <varlistentry>
         <term>
-         <option>--subst-var-by</option><replaceable>varName</replaceable><replaceable>s</replaceable>
+         <option>--subst-var-by</option> <replaceable>varName</replaceable> <replaceable>s</replaceable>
         </term>
         <listitem>
          <para>
@@ -1962,7 +1962,7 @@ substitute ./foo.in ./foo.out \
    </varlistentry>
    <varlistentry xml:id='fun-substituteInPlace'>
     <term>
-     <function>substituteInPlace</function><replaceable>file</replaceable><replaceable>subs</replaceable>
+     <function>substituteInPlace</function> <replaceable>file</replaceable> <replaceable>subs</replaceable>
     </term>
     <listitem>
      <para>
@@ -1973,7 +1973,7 @@ substitute ./foo.in ./foo.out \
    </varlistentry>
    <varlistentry xml:id='fun-substituteAll'>
     <term>
-     <function>substituteAll</function><replaceable>infile</replaceable><replaceable>outfile</replaceable>
+     <function>substituteAll</function> <replaceable>infile</replaceable> <replaceable>outfile</replaceable>
     </term>
     <listitem>
      <para>
@@ -2013,7 +2013,7 @@ echo @foo@
    </varlistentry>
    <varlistentry xml:id='fun-substituteAllInPlace'>
     <term>
-     <function>substituteAllInPlace</function><replaceable>file</replaceable>
+     <function>substituteAllInPlace</function> <replaceable>file</replaceable>
     </term>
     <listitem>
      <para>
@@ -2024,7 +2024,7 @@ echo @foo@
    </varlistentry>
    <varlistentry xml:id='fun-stripHash'>
     <term>
-     <function>stripHash</function><replaceable>path</replaceable>
+     <function>stripHash</function> <replaceable>path</replaceable>
     </term>
     <listitem>
      <para>
@@ -2045,7 +2045,7 @@ someVar=$(stripHash $name)
    </varlistentry>
    <varlistentry xml:id='fun-wrapProgram'>
     <term>
-     <function>wrapProgram</function><replaceable>executable</replaceable><replaceable>makeWrapperArgs</replaceable>
+     <function>wrapProgram</function> <replaceable>executable</replaceable> <replaceable>makeWrapperArgs</replaceable>
     </term>
     <listitem>
      <para>
