From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:07 +0000
Message-ID: <72244.patch.39f16aeb312f@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/39f16aeb312f92e4313d347b6ca4dcb74ae2523e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/TODO.md  | 3 ---
 pkgs/development/idris-modules/TODO.org | 3 +++
 2 files changed, 3 insertions(+), 3 deletions(-)
 delete mode 100644 pkgs/development/idris-modules/TODO.md
 create mode 100644 pkgs/development/idris-modules/TODO.org

diff --git a/pkgs/development/idris-modules/TODO.md b/pkgs/development/idris-modules/TODO.md
deleted file mode 100644
index 4dcaa61829a8..000000000000
--- a/pkgs/development/idris-modules/TODO.md
+++ /dev/null
@@ -1,3 +0,0 @@
-* Build the RTS separately from Idris
-* idris2nix
-* Only require gmp, rts when compiling executables
\ No newline at end of file
diff --git a/pkgs/development/idris-modules/TODO.org b/pkgs/development/idris-modules/TODO.org
new file mode 100644
index 000000000000..a139b834be20
--- /dev/null
+++ b/pkgs/development/idris-modules/TODO.org
@@ -0,0 +1,3 @@
+- Build the RTS separately from Idris
+- idris2nix
+- Only require gmp, rts when compiling executables
