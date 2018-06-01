From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/doc+man: Fixes squishedtogether definitions.
Date: Fri, 01 Jun 2018 01:49:00 +0000
Message-ID: <41344.patch.3a33c586dc66@nixpkgs.nixlore.dev>
In-Reply-To: <41344@nixpkgs.nixlore.dev>
References: <41344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41344/commits/3a33c586dc6698ae48af51afdd534c4cfc3a387e
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/option-types.xml | 22 +++++++++----------
 nixos/doc/manual/man-nixos-install.xml        |  8 +++----
 nixos/doc/manual/man-nixos-option.xml         |  4 ++--
 nixos/doc/manual/man-nixos-rebuild.xml        |  2 +-
 4 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
index 62e68ecd66c6..871cf959ba5c 100644
--- a/nixos/doc/manual/development/option-types.xml
+++ b/nixos/doc/manual/development/option-types.xml
@@ -196,7 +196,7 @@
   <variablelist>
    <varlistentry>
     <term>
-     <varname>types.enum</varname><replaceable>l</replaceable>
+     <varname>types.enum</varname> <replaceable>l</replaceable>
     </term>
     <listitem>
      <para>
@@ -208,7 +208,7 @@
    </varlistentry>
    <varlistentry>
     <term>
-     <varname>types.separatedString</varname><replaceable>sep</replaceable>
+     <varname>types.separatedString</varname> <replaceable>sep</replaceable>
     </term>
     <listitem>
      <para>
@@ -219,7 +219,7 @@
    </varlistentry>
    <varlistentry>
     <term>
-     <varname>types.ints.between</varname><replaceable>lowest</replaceable><replaceable>highest</replaceable>
+     <varname>types.ints.between</varname> <replaceable>lowest</replaceable> <replaceable>highest</replaceable>
     </term>
     <listitem>
      <para>
@@ -231,7 +231,7 @@
    </varlistentry>
    <varlistentry>
     <term>
-     <varname>types.submodule</varname><replaceable>o</replaceable>
+     <varname>types.submodule</varname> <replaceable>o</replaceable>
     </term>
     <listitem>
      <para>
@@ -259,7 +259,7 @@
   <variablelist>
    <varlistentry>
     <term>
-     <varname>types.listOf</varname><replaceable>t</replaceable>
+     <varname>types.listOf</varname> <replaceable>t</replaceable>
     </term>
     <listitem>
      <para>
@@ -270,7 +270,7 @@
    </varlistentry>
    <varlistentry>
     <term>
-     <varname>types.attrsOf</varname><replaceable>t</replaceable>
+     <varname>types.attrsOf</varname> <replaceable>t</replaceable>
     </term>
     <listitem>
      <para>
@@ -282,7 +282,7 @@
    </varlistentry>
    <varlistentry>
     <term>
-     <varname>types.loaOf</varname><replaceable>t</replaceable>
+     <varname>types.loaOf</varname> <replaceable>t</replaceable>
     </term>
     <listitem>
      <para>
@@ -293,7 +293,7 @@
    </varlistentry>
    <varlistentry>
     <term>
-     <varname>types.nullOr</varname><replaceable>t</replaceable>
+     <varname>types.nullOr</varname> <replaceable>t</replaceable>
     </term>
     <listitem>
      <para>
@@ -304,7 +304,7 @@
    </varlistentry>
    <varlistentry>
     <term>
-     <varname>types.uniq</varname><replaceable>t</replaceable>
+     <varname>types.uniq</varname> <replaceable>t</replaceable>
     </term>
     <listitem>
      <para>
@@ -315,7 +315,7 @@
    </varlistentry>
    <varlistentry>
     <term>
-     <varname>types.either</varname><replaceable>t1</replaceable><replaceable>t2</replaceable>
+     <varname>types.either</varname> <replaceable>t1</replaceable> <replaceable>t2</replaceable>
     </term>
     <listitem>
      <para>
@@ -327,7 +327,7 @@
    </varlistentry>
    <varlistentry>
     <term>
-     <varname>types.coercedTo</varname><replaceable>from</replaceable><replaceable>f</replaceable><replaceable>to</replaceable>
+     <varname>types.coercedTo</varname> <replaceable>from</replaceable> <replaceable>f</replaceable> <replaceable>to</replaceable>
     </term>
     <listitem>
      <para>
diff --git a/nixos/doc/manual/man-nixos-install.xml b/nixos/doc/manual/man-nixos-install.xml
index 34b3eef8b212..25f4f40613ac 100644
--- a/nixos/doc/manual/man-nixos-install.xml
+++ b/nixos/doc/manual/man-nixos-install.xml
@@ -62,15 +62,15 @@
     <arg choice='plain'>
      <option>-j</option>
     </arg>
-     </group><replaceable>number</replaceable>
+     </group> <replaceable>number</replaceable>
    </arg>
     
    <arg>
-    <option>--cores</option><replaceable>number</replaceable>
+    <option>--cores</option> <replaceable>number</replaceable>
    </arg>
     
    <arg>
-    <option>--option</option><replaceable>name</replaceable><replaceable>value</replaceable>
+    <option>--option</option> <replaceable>name</replaceable> <replaceable>value</replaceable>
    </arg>
     
    <arg>
@@ -213,7 +213,7 @@
    </varlistentry>
    <varlistentry>
     <term>
-     <option>--option</option><replaceable>name</replaceable><replaceable>value</replaceable>
+     <option>--option</option> <replaceable>name</replaceable> <replaceable>value</replaceable>
     </term>
     <listitem>
      <para>
diff --git a/nixos/doc/manual/man-nixos-option.xml b/nixos/doc/manual/man-nixos-option.xml
index e087a18eba8f..d436cce742a2 100644
--- a/nixos/doc/manual/man-nixos-option.xml
+++ b/nixos/doc/manual/man-nixos-option.xml
@@ -15,7 +15,7 @@
   <cmdsynopsis>
    <command>nixos-option</command> 
    <arg>
-    <option>-I</option><replaceable>path</replaceable>
+    <option>-I</option> <replaceable>path</replaceable>
    </arg>
     
    <arg>
@@ -51,7 +51,7 @@
   <variablelist>
    <varlistentry>
     <term>
-     <option>-I</option><replaceable>path</replaceable>
+     <option>-I</option> <replaceable>path</replaceable>
     </term>
     <listitem>
      <para>
diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
index 1dbcfd329bcd..551a65f5e96b 100644
--- a/nixos/doc/manual/man-nixos-rebuild.xml
+++ b/nixos/doc/manual/man-nixos-rebuild.xml
@@ -76,7 +76,7 @@
     <arg choice='plain'>
      <option>-p</option>
     </arg>
-     </group><replaceable>name</replaceable>
+     </group> <replaceable>name</replaceable>
    </arg>
    <sbr />
    <arg>
