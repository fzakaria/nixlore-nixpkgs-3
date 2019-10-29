From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:13 +0000
Message-ID: <72244.patch.45f9d7b9a4f2@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/45f9d7b9a4f20a9886550e16c16d3503e5cd189f
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/readme.md  | 1 -
 pkgs/misc/vim-plugins/readme.org | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)
 delete mode 100644 pkgs/misc/vim-plugins/readme.md
 create mode 100644 pkgs/misc/vim-plugins/readme.org

diff --git a/pkgs/misc/vim-plugins/readme.md b/pkgs/misc/vim-plugins/readme.md
deleted file mode 100644
index 0758a3e95981..000000000000
--- a/pkgs/misc/vim-plugins/readme.md
+++ /dev/null
@@ -1 +0,0 @@
-Instructions for adding Vim plugins to `nixpkgs` can be found [here](/doc/languages-frameworks/vim.section.md).
diff --git a/pkgs/misc/vim-plugins/readme.org b/pkgs/misc/vim-plugins/readme.org
new file mode 100644
index 000000000000..9adfccbc9268
--- /dev/null
+++ b/pkgs/misc/vim-plugins/readme.org
@@ -0,0 +1,2 @@
+Instructions for adding Vim plugins to =nixpkgs= can be found
+[[/doc/languages-frameworks/vim.section.md][here]].
