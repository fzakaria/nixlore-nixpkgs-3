From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert ".version: remove final newline"
Date: Tue, 24 Apr 2018 18:37:03 +0000
Message-ID: <39416.patch.9f2b67d89b10@nixpkgs.nixlore.dev>
In-Reply-To: <39416@nixpkgs.nixlore.dev>
References: <39416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39416/commits/9f2b67d89b10b2f5375e77c976990f87c869d6fd
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e109784f84d44cc73abeaa6c96c5a5d5bf9e3e06.
---
 .editorconfig | 4 ----
 .version      | 2 +-
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index f5df33889e6b..7b40ff1ff568 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -26,7 +26,3 @@ indent_size = 4
 # Match diffs, avoid to trim trailing whitespace
 [*.{diff,patch}]
 trim_trailing_whitespace = false
-
-# https://github.com/NixOS/nixpkgs/pull/39336#discussion_r183387754
-[.version]
-insert_final_newline = false
diff --git a/.version b/.version
index c1b80a502792..770bde1f44b3 100644
--- a/.version
+++ b/.version
@@ -1 +1 @@
-18.09
\ No newline at end of file
+18.09
