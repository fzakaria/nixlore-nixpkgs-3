From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] doc/stdenv: describe dontConfigure
Date: Wed, 19 Jun 2019 13:07:27 +0000
Message-ID: <63520.patch.c79ec3323e9e@nixpkgs.nixlore.dev>
In-Reply-To: <63520@nixpkgs.nixlore.dev>
References: <63520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63520/commits/c79ec3323e9eee544217742df1e032bb5b601296
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index dbffdad9fdee..9de912274dc7 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -1109,6 +1109,16 @@ passthru.updateScript = [ ../../update.sh pname "--requested-release=unstable" ]
       </para>
      </listitem>
     </varlistentry>
+    <varlistentry>
+     <term>
+      <varname>dontConfigure</varname>
+     </term>
+     <listitem>
+      <para>
+       Set to true to skip the configure phase.
+      </para>
+     </listitem>
+    </varlistentry>
     <varlistentry>
      <term>
       <varname>configureFlagsArray</varname>
