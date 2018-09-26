From: "Graham Christensen" <graham.christensen@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup: drop comment about config behaving differently from buildImage
Date: Wed, 26 Sep 2018 21:59:43 +0000
Message-ID: <47411.patch.d1e46df24bae@nixpkgs.nixlore.dev>
In-Reply-To: <47411@nixpkgs.nixlore.dev>
References: <47411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47411/commits/d1e46df24bae37d69e6eda09bee933f22acbe0ce
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions.xml | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/doc/functions.xml b/doc/functions.xml
index c4cbf0adb203..8223a8b0531c 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -808,12 +808,6 @@ pkgs.dockerTools.buildLayeredImage {
      closure of the final image.
     </para>
 
-    <para>
-     This is different from <function>pkgs.dockerTools.buildImage</function>
-     which does <emphasis>not</emphasis> automatically include the
-     configuration's closure.
-    </para>
-
     <para>
      This allows you to make very simple Docker images with very little code.
      This container will start up and run <command>hello</command>:
