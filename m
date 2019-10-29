From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:53 +0000
Message-ID: <72244.patch.2d40cffc8e02@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/2d40cffc8e02ae84ab3eba7eddb20d4b7eb6a3d4
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions.org |  7 +++++++
 doc/functions.xml | 14 --------------
 2 files changed, 7 insertions(+), 14 deletions(-)
 create mode 100644 doc/functions.org
 delete mode 100644 doc/functions.xml

diff --git a/doc/functions.org b/doc/functions.org
new file mode 100644
index 000000000000..bfbcb099cafc
--- /dev/null
+++ b/doc/functions.org
@@ -0,0 +1,7 @@
+* Functions reference
+  :PROPERTIES:
+  :CUSTOM_ID: chap-functions
+  :END:
+
+The nixpkgs repository has several utility functions to manipulate Nix
+expressions.
diff --git a/doc/functions.xml b/doc/functions.xml
deleted file mode 100644
index 5a9240ec800e..000000000000
--- a/doc/functions.xml
+++ /dev/null
@@ -1,14 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="chap-functions">
- <title>Functions reference</title>
- <para>
-  The nixpkgs repository has several utility functions to manipulate Nix expressions.
- </para>
- <xi:include href="functions/library.xml" />
- <xi:include href="functions/generators.xml" />
- <xi:include href="functions/debug.xml" />
- <xi:include href="functions/prefer-remote-fetch.xml" />
- <xi:include href="functions/nix-gitignore.xml" />
-</chapter>
