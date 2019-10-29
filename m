From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:06 +0000
Message-ID: <72244.patch.edf6327b444e@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/edf6327b444e11ccea8a8f93925d34b81ab11594
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/README.md  | 1 -
 pkgs/development/idris-modules/README.org | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)
 delete mode 100644 pkgs/development/idris-modules/README.md
 create mode 100644 pkgs/development/idris-modules/README.org

diff --git a/pkgs/development/idris-modules/README.md b/pkgs/development/idris-modules/README.md
deleted file mode 100644
index 80b7ccefbcfa..000000000000
--- a/pkgs/development/idris-modules/README.md
+++ /dev/null
@@ -1 +0,0 @@
-Moved to [/doc/languages-frameworks/idris.section.md](/doc/languages-frameworks/idris.section.md)
diff --git a/pkgs/development/idris-modules/README.org b/pkgs/development/idris-modules/README.org
new file mode 100644
index 000000000000..045ca6d37b7c
--- /dev/null
+++ b/pkgs/development/idris-modules/README.org
@@ -0,0 +1 @@
+Moved to [[/doc/languages-frameworks/idris.section.md]]
