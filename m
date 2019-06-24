From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] manual: remind to drop kernels that will get EOL'd
Date: Mon, 24 Jun 2019 15:17:00 +0000
Message-ID: <63735.patch.980b5e0c88d3@nixpkgs.nixlore.dev>
In-Reply-To: <63735@nixpkgs.nixlore.dev>
References: <63735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63735/commits/980b5e0c88d3a4773ca9d7acc054d64062a2d952
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/releases.xml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
index f45fecd16c35..b8f867925cb1 100755
--- a/nixos/doc/manual/development/releases.xml
+++ b/nixos/doc/manual/development/releases.xml
@@ -98,6 +98,16 @@
       <literal>stableBranch</literal> set to false.
      </para>
     </listitem>
+    <listitem>
+     <para>
+      Remove software that we know we will not be able to support,
+      especially if there is a stable alternative. E.g. Check that our
+      Linux kernels'
+      <link xlink:href="https://www.kernel.org/category/releases.html">
+      projected end-of-life</link> are after our release projected
+      end-of-life
+     </para>
+    </listitem>
     <listitem>
      <para>
       Edit changelog at
