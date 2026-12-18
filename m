From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.write-good: 0.5.1 -> 0.5.2
Date: Fri, 18 Dec 2026 11:45:48 +0000
Message-ID: <604179.patch.f2e3321eb2c8@nixpkgs.nixlore.dev>
In-Reply-To: <604179@nixpkgs.nixlore.dev>
References: <604179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604179/commits/f2e3321eb2c80e053d7d358f34e6f0ec4cc30df6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 719830190742..9189100aac25 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -159,12 +159,12 @@ in
 
   write-good = buildStyle rec {
     name = "write-good";
-    version = "0.5.1";
+    version = "0.5.2";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "write-good";
       rev = "v${version}";
-      hash = "sha256-ae0cj1hzFdJ5ztBAMGGV9aKuwOFeW/Tv+1572ds5iGA=";
+      hash = "sha256-WOJYqDtXhhbiLeOgtYHK2fuo/i30/t0kILOson+j1pM=";
     };
     meta = {
       description = "Vale-compatible implementation of the write-good linter";
