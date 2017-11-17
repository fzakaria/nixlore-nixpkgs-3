From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add references to the Wikipedia article of the patch command
Date: Fri, 17 Nov 2017 16:07:38 +0000
Message-ID: <31770.patch.480acb7e3057@nixpkgs.nixlore.dev>
In-Reply-To: <31770@nixpkgs.nixlore.dev>
References: <31770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31770/commits/480acb7e3057216ef31a4b732fcfc28e1542d09f
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #31684
---
 doc/coding-conventions.xml | 4 +++-
 doc/stdenv.xml             | 9 +++++----
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
index 0776e70f14e1..ab67cb8ffa81 100644
--- a/doc/coding-conventions.xml
+++ b/doc/coding-conventions.xml
@@ -662,7 +662,9 @@ src = fetchFromGitHub {
 
 <section xml:id="sec-patches"><title>Patches</title>
   <para>Only patches that are unique to <literal>nixpkgs</literal> should be
-    included in <literal>nixpkgs</literal> source.</para>
+  included in <literal>nixpkgs</literal> source. For further information about
+  patches refer to the <link xlink:href="https://en.wikipedia.org/wiki/Patch_%28Unix%29">
+  Wikipedia article</link>.</para>
   <para>Patches available online should be retrieved using
     <literal>fetchpatch</literal>.</para>
   <para>
diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 46b562a794f0..474883a6920a 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -532,10 +532,11 @@ Additional file types can be supported by setting the
 
   <varlistentry>
     <term><varname>patches</varname></term>
-    <listitem><para>The list of patches.  They must be in the format
-    accepted by the <command>patch</command> command, and may
-    optionally be compressed using <command>gzip</command>
-    (<filename>.gz</filename>), <command>bzip2</command>
+    <listitem><para>The list of patches. They must be in the format
+    accepted by the <command>patch</command> command (for further information
+    refer to the <link xlink:href="https://en.wikipedia.org/wiki/Patch_%28Unix%29">
+    Wikipedia article</link>), and may optionally be compressed using
+    <command>gzip</command> (<filename>.gz</filename>), <command>bzip2</command>
     (<filename>.bz2</filename>) or <command>xz</command>
     (<filename>.xz</filename>).</para></listitem>
   </varlistentry>
