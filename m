From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:10 +0000
Message-ID: <72244.patch.69d601611fba@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/69d601611fba649e5647ac05ca0bbe5d89870607
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/google-clasp/README.md  | 6 ------
 pkgs/development/misc/google-clasp/README.org | 7 +++++++
 2 files changed, 7 insertions(+), 6 deletions(-)
 delete mode 100644 pkgs/development/misc/google-clasp/README.md
 create mode 100644 pkgs/development/misc/google-clasp/README.org

diff --git a/pkgs/development/misc/google-clasp/README.md b/pkgs/development/misc/google-clasp/README.md
deleted file mode 100644
index 9adf2255380e..000000000000
--- a/pkgs/development/misc/google-clasp/README.md
+++ /dev/null
@@ -1,6 +0,0 @@
-## How to update
-
-1. bump version of `@google/clasp` in [node-packages.json](./node-packages.json)
-2. run [generate.sh](./generate.sh)
-3. set the same version in [default.nix](./default.nix)
-4. build and test it
diff --git a/pkgs/development/misc/google-clasp/README.org b/pkgs/development/misc/google-clasp/README.org
new file mode 100644
index 000000000000..7f8257dd7de3
--- /dev/null
+++ b/pkgs/development/misc/google-clasp/README.org
@@ -0,0 +1,7 @@
+** How to update
+
+1. bump version of =@google/clasp= in
+   [[./node-packages.json][node-packages.json]]
+2. run [[./generate.sh][generate.sh]]
+3. set the same version in [[./default.nix][default.nix]]
+4. build and test it
