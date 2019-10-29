From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:14 +0000
Message-ID: <72244.patch.e69d8b87f8bf@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/e69d8b87f8bfb02e4f9b31eaa0323bed3d5217b8
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/manual.org |  1 +
 doc/manual.xml | 41 -----------------------------------------
 2 files changed, 1 insertion(+), 41 deletions(-)
 create mode 100644 doc/manual.org
 delete mode 100644 doc/manual.xml

diff --git a/doc/manual.org b/doc/manual.org
new file mode 100644
index 000000000000..8b137891791f
--- /dev/null
+++ b/doc/manual.org
@@ -0,0 +1 @@
+
diff --git a/doc/manual.xml b/doc/manual.xml
deleted file mode 100644
index 1f69872d2a72..000000000000
--- a/doc/manual.xml
+++ /dev/null
@@ -1,41 +0,0 @@
-<book xmlns="http://docbook.org/ns/docbook"
-      xmlns:xi="http://www.w3.org/2001/XInclude">
- <info>
-  <title>Nixpkgs Users and Contributors Guide</title>
-  <subtitle>Version <xi:include href=".version" parse="text" />
-  </subtitle>
- </info>
- <xi:include href="preface.chapter.xml" />
- <part>
-  <title>Using Nixpkgs</title>
-  <xi:include href="using/configuration.xml" />
-  <xi:include href="using/overlays.xml" />
-  <xi:include href="using/overrides.xml" />
-  <xi:include href="functions.xml" />
- </part>
- <part>
-  <title>Standard environment</title>
-  <xi:include href="stdenv/stdenv.xml" />
-  <xi:include href="stdenv/meta.xml" />
-  <xi:include href="stdenv/multiple-output.xml" />
-  <xi:include href="stdenv/cross-compilation.xml" />
-  <xi:include href="stdenv/platform-notes.xml" />
- </part>
- <part>
-  <title>Builders</title>
-  <xi:include href="builders/fetchers.xml" />
-  <xi:include href="builders/trivial-builders.xml" />
-  <xi:include href="builders/special.xml" />
-  <xi:include href="builders/images.xml" />
-  <xi:include href="languages-frameworks/index.xml" />
-  <xi:include href="builders/packages/index.xml" />
- </part>
- <part>
-  <title>Contributing to Nixpkgs</title>
-  <xi:include href="contributing/quick-start.xml" />
-  <xi:include href="contributing/coding-conventions.xml" />
-  <xi:include href="contributing/submitting-changes.xml" />
-  <xi:include href="contributing/reviewing-contributions.xml" />
-  <xi:include href="contributing/contributing-to-documentation.xml" />
- </part>
-</book>
