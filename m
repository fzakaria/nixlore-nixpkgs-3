From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minuspod: 2.101.11 -> 2.102.25
Date: Thu, 17 Dec 2026 05:54:41 +0000
Message-ID: <603518.patch.520638ab58f2@nixpkgs.nixlore.dev>
In-Reply-To: <603518@nixpkgs.nixlore.dev>
References: <603518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603518/commits/520638ab58f280d74341c5724b28242d6974e520
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61f84e0d4b8399b63ec694456d9eab0d07e78663)
---
 pkgs/by-name/mi/minuspod/frontend.nix | 2 +-
 pkgs/by-name/mi/minuspod/package.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minuspod/frontend.nix b/pkgs/by-name/mi/minuspod/frontend.nix
index 468b9b101efa..2684584c71e3 100644
--- a/pkgs/by-name/mi/minuspod/frontend.nix
+++ b/pkgs/by-name/mi/minuspod/frontend.nix
@@ -14,7 +14,7 @@ buildNpmPackage {
 
   nodejs = nodejs_26;
 
-  npmDepsHash = "sha256-MR9ehQ5sVWip/G4tELxl4ybt4qA+YhfbVKTT5ImU3tc=";
+  npmDepsHash = "sha256-s0ZS1TXlIiJRyMMtLINnkQdu2zZWgB8x/N0sNdSfR8M=";
 
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/mi/minuspod/package.nix b/pkgs/by-name/mi/minuspod/package.nix
index 34fb921d0f32..3f44c5403e64 100644
--- a/pkgs/by-name/mi/minuspod/package.nix
+++ b/pkgs/by-name/mi/minuspod/package.nix
@@ -12,13 +12,13 @@
 }:
 
 let
-  version = "2.101.11";
+  version = "2.102.25";
 
   src = fetchFromGitHub {
     owner = "ttlequals0";
     repo = "MinusPod";
     tag = "v${version}";
-    hash = "sha256-cvIWLZjdzoohf4VogKKXBhujHmqdE+jpo5crOtl2qWo=";
+    hash = "sha256-5s9hVfgin7/C4TxFKhpEo3nl23xJTA4MOawkmuamQjs=";
   };
 
   frontend = callPackage ./frontend.nix {
