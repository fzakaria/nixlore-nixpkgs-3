From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:01 +0000
Message-ID: <72244.patch.2ac9f3608c42@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/2ac9f3608c4293c64ad783d4218acac05454dd49
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/README.md  | 10 ----------
 pkgs/applications/office/libreoffice/README.org | 13 +++++++++++++
 2 files changed, 13 insertions(+), 10 deletions(-)
 delete mode 100644 pkgs/applications/office/libreoffice/README.md
 create mode 100644 pkgs/applications/office/libreoffice/README.org

diff --git a/pkgs/applications/office/libreoffice/README.md b/pkgs/applications/office/libreoffice/README.md
deleted file mode 100644
index eb21fe2f441e..000000000000
--- a/pkgs/applications/office/libreoffice/README.md
+++ /dev/null
@@ -1,10 +0,0 @@
-LibreOffice
-===========
-
-To generate `libreoffice-srcs.nix`:
-
-    nix-shell default-gen-shell.nix --run generate
-
-To generate `libreoffice-srcs-still.nix`:
-
-    nix-shell still-gen-shell.nix --run generate
diff --git a/pkgs/applications/office/libreoffice/README.org b/pkgs/applications/office/libreoffice/README.org
new file mode 100644
index 000000000000..9994cb91d23b
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/README.org
@@ -0,0 +1,13 @@
+* LibreOffice
+
+To generate =libreoffice-srcs.nix=:
+
+#+BEGIN_EXAMPLE
+  nix-shell default-gen-shell.nix --run generate
+#+END_EXAMPLE
+
+To generate =libreoffice-srcs-still.nix=:
+
+#+BEGIN_EXAMPLE
+  nix-shell still-gen-shell.nix --run generate
+#+END_EXAMPLE
