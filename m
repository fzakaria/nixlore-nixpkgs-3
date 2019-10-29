From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:08 +0000
Message-ID: <72244.patch.0d26bac21a98@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/0d26bac21a98dcc79518cd296136eec01cf336a3
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/catch_conflicts/README.md   | 13 -------------
 .../interpreters/python/catch_conflicts/README.org  | 13 +++++++++++++
 2 files changed, 13 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/catch_conflicts/README.md
 create mode 100644 pkgs/development/interpreters/python/catch_conflicts/README.org

diff --git a/pkgs/development/interpreters/python/catch_conflicts/README.md b/pkgs/development/interpreters/python/catch_conflicts/README.md
deleted file mode 100644
index d144b80e3385..000000000000
--- a/pkgs/development/interpreters/python/catch_conflicts/README.md
+++ /dev/null
@@ -1,13 +0,0 @@
-
-
-catch_conflicts.py
-==================
-
-The file catch_conflicts.py is in a subdirectory because, if it isn't, the
-/nix/store/ directory is added to sys.path causing a delay when building.
-
-Pointers:
-
-- https://docs.python.org/3/library/sys.html#sys.path
-
-- https://github.com/NixOS/nixpkgs/pull/23600
diff --git a/pkgs/development/interpreters/python/catch_conflicts/README.org b/pkgs/development/interpreters/python/catch_conflicts/README.org
new file mode 100644
index 000000000000..a2f3ca1608ee
--- /dev/null
+++ b/pkgs/development/interpreters/python/catch_conflicts/README.org
@@ -0,0 +1,13 @@
+* catch_conflicts.py
+
+The file catch_conflicts.py is in a subdirectory because, if it isn't,
+the /nix/store/ directory is added to sys.path causing a delay when
+building.
+
+Pointers:
+
+- https://docs.python.org/3/library/sys.html#sys.path
+
+- https://github.com/NixOS/nixpkgs/pull/23600
+
+
