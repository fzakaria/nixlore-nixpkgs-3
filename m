From: "Georges Dubus" <georges.dubus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix stdenv.xml
Date: Thu, 11 Jul 2019 11:23:47 +0000
Message-ID: <64620.patch.ca9244cde383@nixpkgs.nixlore.dev>
In-Reply-To: <64620@nixpkgs.nixlore.dev>
References: <64620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64620/commits/ca9244cde383efb5b177eba3fba6c174e389eb8a
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A duplicated opening tag caused the linter to fail, blocking the whole
nixpkgs-unstable channel.
---
 doc/stdenv.xml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 1dd8ea8cabab..fbb84b03a8d5 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -997,7 +997,6 @@ passthru.updateScript = [ ../../update.sh pname "--requested-release=unstable" ]
       </para>
      </listitem>
     </varlistentry>
-    <varlistentry>
     <varlistentry>
      <term>
       <varname>dontMakeSourcesWritable</varname>
