From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] valeStyles.proselint: 0.4.0 -> 0.4.2
Date: Sat, 21 Nov 2026 12:31:58 +0000
Message-ID: <591265.patch.0b75d7984ab0@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/0b75d7984ab0e65ab2a28e93a1e351aae17e8980
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 4045e311d6f2..fe055053ab2a 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -110,12 +110,12 @@ in
 
   proselint = buildStyle rec {
     name = "proselint";
-    version = "0.4.0";
+    version = "0.4.2";
     src = fetchFromGitHub {
       owner = "errata-ai";
       repo = "proselint";
       rev = "v${version}";
-      hash = "sha256-3wndoHh7FqOjbLpji80lf91y8Na6ZKNf1JidxFMrJ+I=";
+      hash = "sha256-geNhAwoh2xU+zCwLlJsrGnl2IZsE7TmNqy2IWtDuJc4=";
     };
     meta = {
       description = "Vale-compatible implementation of Python's proselint linter";
