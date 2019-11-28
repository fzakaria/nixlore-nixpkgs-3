From: =?utf-8?q?Marc_Busqu=C3=A9?= <marc@lamarciana.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/stdenv: Add docs for 'dontInstall' variable
Date: Thu, 28 Nov 2019 16:11:25 +0000
Message-ID: <74506.patch.9c68888e2ea0@nixpkgs.nixlore.dev>
In-Reply-To: <74506@nixpkgs.nixlore.dev>
References: <74506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74506/commits/9c68888e2ea0dac922d89e1dbf113bdd1698fb19
X-GitHub-Login: waiting-for-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.xml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
index 49699d7168dd..1e97bf6157bb 100644
--- a/doc/stdenv/stdenv.xml
+++ b/doc/stdenv/stdenv.xml
@@ -1123,6 +1123,16 @@ preBuild = ''
 
    <variablelist>
     <title>Variables controlling the install phase</title>
+     <varlistentry>
+     <term>
+       <varname>dontInstall</varname>
+     </term>
+     <listitem>
+      <para>
+       Set to true to skip the install phase.
+      </para>
+     </listitem>
+    </varlistentry>
     <varlistentry>
      <term>
       <varname>makeFlags</varname> / <varname>makeFlagsArray</varname> / <varname>makefile</varname>
