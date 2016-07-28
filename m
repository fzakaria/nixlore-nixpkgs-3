From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] DOC: do not require lowercase in package names
Date: Thu, 28 Jul 2016 08:41:42 +0000
Message-ID: <17331.patch.66b71a92b277@nixpkgs.nixlore.dev>
In-Reply-To: <17331@nixpkgs.nixlore.dev>
References: <17331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17331/commits/66b71a92b2771c979cc2b91bbdb527d4cccec6c6
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but instead stick to the name upstream uses.
---
 doc/coding-conventions.xml | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
index 8105611f2bac..a45e4aa51970 100644
--- a/doc/coding-conventions.xml
+++ b/doc/coding-conventions.xml
@@ -244,11 +244,6 @@ bound to the variable name <varname>e2fsprogs</varname> in
   <listitem><para>Generally, try to stick to the upstream package
   name.</para></listitem>
 
-  <listitem><para>Don’t use uppercase letters in the
-  <literal>name</literal> attribute — e.g.,
-  <literal>"mplayer-1.0rc2"</literal> instead of
-  <literal>"MPlayer-1.0rc2"</literal>.</para></listitem>
-
   <listitem><para>The version part of the <literal>name</literal>
   attribute <emphasis>must</emphasis> start with a digit (following a
   dash) — e.g., <literal>"hello-0.3.1rc2"</literal>.</para></listitem>
