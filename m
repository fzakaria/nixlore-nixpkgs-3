From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:26 +0000
Message-ID: <72244.patch.e5bce80d35f7@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/e5bce80d35f70ca281002d564976afad87d38e69
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/images.org |  6 ++++++
 doc/builders/images.xml | 12 ------------
 2 files changed, 6 insertions(+), 12 deletions(-)
 create mode 100644 doc/builders/images.org
 delete mode 100644 doc/builders/images.xml

diff --git a/doc/builders/images.org b/doc/builders/images.org
new file mode 100644
index 000000000000..df3a49d8cac9
--- /dev/null
+++ b/doc/builders/images.org
@@ -0,0 +1,6 @@
+* Images
+  :PROPERTIES:
+  :CUSTOM_ID: chap-images
+  :END:
+
+This chapter describes tools for creating various types of images.
diff --git a/doc/builders/images.xml b/doc/builders/images.xml
deleted file mode 100644
index 5e042a8ada80..000000000000
--- a/doc/builders/images.xml
+++ /dev/null
@@ -1,12 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="chap-images">
- <title>Images</title>
- <para>
-  This chapter describes tools for creating various types of images.
- </para>
- <xi:include href="images/appimagetools.xml" />
- <xi:include href="images/dockertools.xml" />
- <xi:include href="images/ocitools.xml" />
- <xi:include href="images/snaptools.xml" />
-</chapter>
