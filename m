From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] remove the tool-versions, should not be tracked
Date: Sat, 14 Jul 2018 01:23:16 +0000
Message-ID: <43507.patch.a351ae49e8ad@nixpkgs.nixlore.dev>
In-Reply-To: <43507@nixpkgs.nixlore.dev>
References: <43507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43507/commits/a351ae49e8ad1f26beafc708db2848496c6da10e
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/bazel/.gitignore     | 1 +
 pkgs/test/bazel/.tool-versions | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)
 delete mode 100644 pkgs/test/bazel/.tool-versions

diff --git a/pkgs/test/bazel/.gitignore b/pkgs/test/bazel/.gitignore
index b616d6ef3c96..901956f7ab12 100644
--- a/pkgs/test/bazel/.gitignore
+++ b/pkgs/test/bazel/.gitignore
@@ -1,3 +1,4 @@
 node_modules
 vendor
 bazel-*/
+.tool-versions
diff --git a/pkgs/test/bazel/.tool-versions b/pkgs/test/bazel/.tool-versions
deleted file mode 100644
index c61be1e08c00..000000000000
--- a/pkgs/test/bazel/.tool-versions
+++ /dev/null
@@ -1 +0,0 @@
-bazel 0.13.0
