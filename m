From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] kill bazel links
Date: Sat, 14 Jul 2018 01:23:17 +0000
Message-ID: <43507.patch.7b644c2fa1d1@nixpkgs.nixlore.dev>
In-Reply-To: <43507@nixpkgs.nixlore.dev>
References: <43507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43507/commits/7b644c2fa1d1168a0688765331a5c23f87c63c81
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/bazel/.gitignore     | 2 +-
 pkgs/test/bazel/bazel-bazel    | 1 -
 pkgs/test/bazel/bazel-bin      | 1 -
 pkgs/test/bazel/bazel-genfiles | 1 -
 pkgs/test/bazel/bazel-out      | 1 -
 pkgs/test/bazel/bazel-testlogs | 1 -
 6 files changed, 1 insertion(+), 6 deletions(-)
 delete mode 120000 pkgs/test/bazel/bazel-bazel
 delete mode 120000 pkgs/test/bazel/bazel-bin
 delete mode 120000 pkgs/test/bazel/bazel-genfiles
 delete mode 120000 pkgs/test/bazel/bazel-out
 delete mode 120000 pkgs/test/bazel/bazel-testlogs

diff --git a/pkgs/test/bazel/.gitignore b/pkgs/test/bazel/.gitignore
index 901956f7ab12..c5af40387955 100644
--- a/pkgs/test/bazel/.gitignore
+++ b/pkgs/test/bazel/.gitignore
@@ -1,4 +1,4 @@
 node_modules
 vendor
-bazel-*/
+bazel-*
 .tool-versions
diff --git a/pkgs/test/bazel/bazel-bazel b/pkgs/test/bazel/bazel-bazel
deleted file mode 120000
index 2591c78b256f..000000000000
--- a/pkgs/test/bazel/bazel-bazel
+++ /dev/null
@@ -1 +0,0 @@
-/home/kalbasit/.cache/bazel/_bazel_kalbasit/61aa1d2a671723c542d4a1c85ce4fd35/execroot/nix_test
\ No newline at end of file
diff --git a/pkgs/test/bazel/bazel-bin b/pkgs/test/bazel/bazel-bin
deleted file mode 120000
index d9de66953ab6..000000000000
--- a/pkgs/test/bazel/bazel-bin
+++ /dev/null
@@ -1 +0,0 @@
-/home/kalbasit/.cache/bazel/_bazel_kalbasit/61aa1d2a671723c542d4a1c85ce4fd35/execroot/nix_test/bazel-out/k8-fastbuild/bin
\ No newline at end of file
diff --git a/pkgs/test/bazel/bazel-genfiles b/pkgs/test/bazel/bazel-genfiles
deleted file mode 120000
index 226d53acb907..000000000000
--- a/pkgs/test/bazel/bazel-genfiles
+++ /dev/null
@@ -1 +0,0 @@
-/home/kalbasit/.cache/bazel/_bazel_kalbasit/61aa1d2a671723c542d4a1c85ce4fd35/execroot/nix_test/bazel-out/k8-fastbuild/genfiles
\ No newline at end of file
diff --git a/pkgs/test/bazel/bazel-out b/pkgs/test/bazel/bazel-out
deleted file mode 120000
index fa2e8de4a79b..000000000000
--- a/pkgs/test/bazel/bazel-out
+++ /dev/null
@@ -1 +0,0 @@
-/home/kalbasit/.cache/bazel/_bazel_kalbasit/61aa1d2a671723c542d4a1c85ce4fd35/execroot/nix_test/bazel-out
\ No newline at end of file
diff --git a/pkgs/test/bazel/bazel-testlogs b/pkgs/test/bazel/bazel-testlogs
deleted file mode 120000
index 2f393e1e0153..000000000000
--- a/pkgs/test/bazel/bazel-testlogs
+++ /dev/null
@@ -1 +0,0 @@
-/home/kalbasit/.cache/bazel/_bazel_kalbasit/61aa1d2a671723c542d4a1c85ce4fd35/execroot/nix_test/bazel-out/k8-fastbuild/testlogs
\ No newline at end of file
