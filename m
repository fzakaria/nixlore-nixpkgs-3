From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] doc/stdenv: describe dontUnpack
Date: Wed, 19 Jun 2019 13:07:30 +0000
Message-ID: <63520.patch.b10e4624041c@nixpkgs.nixlore.dev>
In-Reply-To: <63520@nixpkgs.nixlore.dev>
References: <63520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63520/commits/b10e4624041cbbc824c034ee91bdca90d1132958
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 9de912274dc7..1dd8ea8cabab 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -987,6 +987,17 @@ passthru.updateScript = [ ../../update.sh pname "--requested-release=unstable" ]
       </para>
      </listitem>
     </varlistentry>
+    <varlistentry>
+     <term>
+      <varname>dontUnpack</varname>
+     </term>
+     <listitem>
+      <para>
+       Set to true to skip the unpack phase.
+      </para>
+     </listitem>
+    </varlistentry>
+    <varlistentry>
     <varlistentry>
      <term>
       <varname>dontMakeSourcesWritable</varname>
