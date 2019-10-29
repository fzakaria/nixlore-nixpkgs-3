From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:12 +0000
Message-ID: <72244.patch.268b9b46af9c@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/268b9b46af9c97f73d6b1a9e8ee023d20ca0af2e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/README.md  | 1 -
 pkgs/development/node-packages/README.org | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)
 delete mode 100644 pkgs/development/node-packages/README.md
 create mode 100644 pkgs/development/node-packages/README.org

diff --git a/pkgs/development/node-packages/README.md b/pkgs/development/node-packages/README.md
deleted file mode 100644
index 9760285a915e..000000000000
--- a/pkgs/development/node-packages/README.md
+++ /dev/null
@@ -1 +0,0 @@
-Moved to [/doc/languages-frameworks/node.section.md](/doc/languages-frameworks/node.section.md)
diff --git a/pkgs/development/node-packages/README.org b/pkgs/development/node-packages/README.org
new file mode 100644
index 000000000000..a9fe0569641a
--- /dev/null
+++ b/pkgs/development/node-packages/README.org
@@ -0,0 +1 @@
+Moved to [[/doc/languages-frameworks/node.section.md]]
