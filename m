From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] doc/stdenv: document prefixKey
Date: Mon, 19 Nov 2018 05:24:35 +0000
Message-ID: <50674.patch.4621d14b4a2d@nixpkgs.nixlore.dev>
In-Reply-To: <50674@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674/commits/4621d14b4a2dc44c60222453e59c546bbfcea792
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a useful thing to document
---
 doc/stdenv.xml | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index e0d97e42e4cd..68f07bfe21e3 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -1076,6 +1076,17 @@ passthru = {
       </para>
      </listitem>
     </varlistentry>
+    <varlistentry>
+     <term>
+      <varname>prefixKey</varname>
+     </term>
+     <listitem>
+      <para>
+       The key to use when specifying the prefix. By default, this is set to
+       <option>--prefix=</option> as that is used by the majority of packages.
+      </para>
+     </listitem>
+    </varlistentry>
     <varlistentry>
      <term>
       <varname>dontAddDisableDepTrack</varname>
