From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] doc/stdenv: document dontPruneLibtoolFiles
Date: Thu, 03 Jan 2019 01:14:28 +0000
Message-ID: <53256.patch.743d03bafc76@nixpkgs.nixlore.dev>
In-Reply-To: <53256@nixpkgs.nixlore.dev>
References: <53256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53256/commits/743d03bafc7650aa3ac8a7291158bb835fd861e1
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 4ef89991d2f2..f7e7b924f41e 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -1662,6 +1662,18 @@ installTargets = "install-bin install-doc";</programlisting>
       </para>
      </listitem>
     </varlistentry>
+    <varlistentry>
+     <term>
+      <varname>dontPruneLibtoolFiles</varname>
+     </term>
+     <listitem>
+      <para>
+       If set, libtool <literal>.la</literal> files associated with shared
+       libraries won't have their <literal>dependency_libs</literal> field
+       cleared.
+      </para>
+     </listitem>
+    </varlistentry>
     <varlistentry>
      <term>
       <varname>forceShare</varname>
