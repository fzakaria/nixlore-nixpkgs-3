From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:33 +0000
Message-ID: <72244.patch.b1da1614a486@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/b1da1614a486ab009741ac585c3af31df48fd539
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/index.org |  8 ++++++++
 doc/builders/packages/index.xml | 23 -----------------------
 2 files changed, 8 insertions(+), 23 deletions(-)
 create mode 100644 doc/builders/packages/index.org
 delete mode 100644 doc/builders/packages/index.xml

diff --git a/doc/builders/packages/index.org b/doc/builders/packages/index.org
new file mode 100644
index 000000000000..eea74dd5f3bd
--- /dev/null
+++ b/doc/builders/packages/index.org
@@ -0,0 +1,8 @@
+* Packages
+  :PROPERTIES:
+  :CUSTOM_ID: chap-packages
+  :END:
+
+This chapter contains information about how to use and maintain the Nix
+expressions for a number of specific packages, such as the Linux kernel
+or X.org.
diff --git a/doc/builders/packages/index.xml b/doc/builders/packages/index.xml
deleted file mode 100644
index 9f3f58a8d903..000000000000
--- a/doc/builders/packages/index.xml
+++ /dev/null
@@ -1,23 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="chap-packages">
- <title>Packages</title>
- <para>
-  This chapter contains information about how to use and maintain the Nix expressions for a number of specific packages, such as the Linux kernel or X.org.
- </para>
- <xi:include href="citrix.xml" />
- <xi:include href="dlib.xml" />
- <xi:include href="eclipse.xml" />
- <xi:include href="elm.xml" />
- <xi:include href="emacs.xml" />
- <xi:include href="ibus.xml" />
- <xi:include href="kakoune.xml" />
- <xi:include href="linux.xml" />
- <xi:include href="locales.xml" />
- <xi:include href="nginx.xml" />
- <xi:include href="opengl.xml" />
- <xi:include href="shell-helpers.xml" />
- <xi:include href="steam.xml" />
- <xi:include href="weechat.xml" />
- <xi:include href="xorg.xml" />
-</chapter>
