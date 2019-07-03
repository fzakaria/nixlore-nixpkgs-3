From: "Chris Gahan" <chris@ill-logic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installing-pxe.xml bullet list
Date: Wed, 03 Jul 2019 14:31:04 +0000
Message-ID: <64254.patch.afd4f2a197bb@nixpkgs.nixlore.dev>
In-Reply-To: <64254@nixpkgs.nixlore.dev>
References: <64254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64254/commits/afd4f2a197bbd6fcf47b1cedcb3999f8c2a18863
X-GitHub-Login: epitron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bullet list wasn't in bullet form. Fixed!
---
 .../manual/installation/installing-pxe.xml    | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/installation/installing-pxe.xml b/nixos/doc/manual/installation/installing-pxe.xml
index 94199e5e028d..1913766ac2d3 100644
--- a/nixos/doc/manual/installation/installing-pxe.xml
+++ b/nixos/doc/manual/installation/installing-pxe.xml
@@ -20,11 +20,24 @@ nix-build -A netboot nixos/release.nix
 </programlisting>
 
  <para>
-  This will create a <literal>result</literal> directory containing: *
-  <literal>bzImage</literal> – the Linux kernel * <literal>initrd</literal>
-  – the initrd file * <literal>netboot.ipxe</literal> – an example ipxe
-  script demonstrating the appropriate kernel command line arguments for this
-  image
+  This will create a <literal>result</literal> directory containing: 
+   
+  <listitem>
+   <para>
+     <literal>bzImage</literal> – the Linux kernel 
+   </para>
+  </listitem>
+  <listitem>
+   <para>
+     <literal>initrd</literal> – the initrd file 
+   </para>
+  </listitem>
+  <listitem>
+   <para>
+     <literal>netboot.ipxe</literal> – an example ipxe script demonstrating the appropriate kernel command line arguments for this image
+   </para>
+  </listitem>
+ </orderedlist>
  </para>
 
  <para>
