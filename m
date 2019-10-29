From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:11 +0000
Message-ID: <72244.patch.4f2d31d7cb00@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/4f2d31d7cb0013d2d497d6b195abc3fb0bbbc24f
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/README.md  | 1 -
 pkgs/development/r-modules/README.org | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)
 delete mode 100644 pkgs/development/r-modules/README.md
 create mode 100644 pkgs/development/r-modules/README.org

diff --git a/pkgs/development/r-modules/README.md b/pkgs/development/r-modules/README.md
deleted file mode 100644
index e6fd09d76471..000000000000
--- a/pkgs/development/r-modules/README.md
+++ /dev/null
@@ -1 +0,0 @@
-Moved to [/doc/languages-frameworks/r.section.md](/doc/languages-frameworks/r.section.md)
diff --git a/pkgs/development/r-modules/README.org b/pkgs/development/r-modules/README.org
new file mode 100644
index 000000000000..a9c03b7d8c7b
--- /dev/null
+++ b/pkgs/development/r-modules/README.org
@@ -0,0 +1 @@
+Moved to [[/doc/languages-frameworks/r.section.md]]
