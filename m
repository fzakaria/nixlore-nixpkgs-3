From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] Add Doxyfile for lib/**/*.nix
Date: Sat, 03 Feb 2018 15:37:59 +0000
Message-ID: <34558.patch.2e3666eadb24@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558/commits/2e3666eadb24854e7cff12d90fc57f210c393ba1
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Doxyfile | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 Doxyfile

diff --git a/Doxyfile b/Doxyfile
new file mode 100644
index 000000000000..f1596d42df90
--- /dev/null
+++ b/Doxyfile
@@ -0,0 +1,21 @@
+# Doxyfile 1.8.11
+
+# This file describes the settings to be used by the documentation system
+# doxygen (www.doxygen.org) for a project.
+#
+# All text after a double hash (##) is considered a comment and is placed in
+# front of the TAG it is preceding.
+#
+# All text after a single hash (#) is considered a comment and will be ignored.
+# The format is:
+# TAG = value [value, ...]
+# For lists, items can also be appended using:
+# TAG += value [value, ...]
+# Values that contain spaces should be placed between quotes (\" \").
+
+PROJECT_NAME           = "nixpkgs builtins"
+FILE_PATTERNS          = *.nix
+EXTENSION_MAPPING      = nix=c++
+INPUT                  = lib
+RECURSIVE              = YES
+TAB_SIZE               = 2
\ No newline at end of file
