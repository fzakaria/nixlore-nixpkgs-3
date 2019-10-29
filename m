From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:44 +0000
Message-ID: <72244.patch.8de6ca5e744d@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/8de6ca5e744dee516480cd253f114786d411907f
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/special.org |  6 ++++++
 doc/builders/special.xml | 10 ----------
 2 files changed, 6 insertions(+), 10 deletions(-)
 create mode 100644 doc/builders/special.org
 delete mode 100644 doc/builders/special.xml

diff --git a/doc/builders/special.org b/doc/builders/special.org
new file mode 100644
index 000000000000..0a43fc6e961a
--- /dev/null
+++ b/doc/builders/special.org
@@ -0,0 +1,6 @@
+* Special builders
+  :PROPERTIES:
+  :CUSTOM_ID: chap-special
+  :END:
+
+This chapter describes several special builders.
diff --git a/doc/builders/special.xml b/doc/builders/special.xml
deleted file mode 100644
index 15fdba9a0419..000000000000
--- a/doc/builders/special.xml
+++ /dev/null
@@ -1,10 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="chap-special">
- <title>Special builders</title>
- <para>
-  This chapter describes several special builders.
- </para>
- <xi:include href="special/fhs-environments.xml" />
- <xi:include href="special/mkshell.xml" />
-</chapter>
