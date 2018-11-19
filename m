From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] doc/cross-compilation: remove reference to old wiki
Date: Mon, 19 Nov 2018 05:24:41 +0000
Message-ID: <50674.patch.c2e6a4362a5d@nixpkgs.nixlore.dev>
In-Reply-To: <50674@nixpkgs.nixlore.dev>
References: <50674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50674/commits/c2e6a4362a5d2b1e4dfe985ae8a40f3486d1ee38
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The link doesn’t work and it’s not very important to the documentation anyway.
---
 doc/cross-compilation.xml | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
index ac68e6760bb3..a41240570c6d 100644
--- a/doc/cross-compilation.xml
+++ b/doc/cross-compilation.xml
@@ -366,13 +366,6 @@
  <section xml:id="sec-cross-usage">
   <title>Cross-building packages</title>
 
-  <note>
-   <para>
-    More information needs to be moved from the old wiki, especially <link
-    xlink:href="https://nixos.org/wiki/CrossCompiling" />, for this section.
-   </para>
-  </note>
-
   <para>
    Nixpkgs can be instantiated with <varname>localSystem</varname> alone, in
    which case there is no cross-compiling and everything is built by and for
