From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] manual: add upgrading nix section
Date: Fri, 01 Jul 2016 04:07:47 +0000
Message-ID: <16634.patch.ee6a5c68a3f8@nixpkgs.nixlore.dev>
In-Reply-To: <16634@nixpkgs.nixlore.dev>
References: <16634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16634/commits/ee6a5c68a3f820f538f42b63ce943b4dae150319
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/manual.xml          |  1 +
 doc/troubleshooting.xml | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 doc/troubleshooting.xml

diff --git a/doc/manual.xml b/doc/manual.xml
index 32e94e8e59c5..19acf0d15f3d 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -21,5 +21,6 @@
   <xi:include href="coding-conventions.xml" />
   <xi:include href="submitting-changes.xml" />
   <xi:include href="contributing.xml" />
+  <xi:include href="troubleshooting.xml" />
 
 </book>
diff --git a/doc/troubleshooting.xml b/doc/troubleshooting.xml
new file mode 100644
index 000000000000..e31afe0f5810
--- /dev/null
+++ b/doc/troubleshooting.xml
@@ -0,0 +1,20 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xml:id="chap-troubleshooting">
+
+<title>Troubleshooting</title>
+
+<section xml:id="upgrading-nix">
+  <title>Upgrading Nix</title>
+  <para>
+    Nixpkgs having a requirement on Nix version, it can happen that Nix is too 
+    old to evaluate Nixpkgs.
+  </para>
+  <para>
+    In that case, it is possible to upgrade Nix to the latest version using 
+    pre-compiled packages: <link 
+      xlink:href="https://hydra.nixos.org/release/nix/nix-1.11.2">Nix 
+      1.11.2</link>.
+  </para>
+</section>
+</chapter>
