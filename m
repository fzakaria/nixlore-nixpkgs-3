From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-markdownlint: 0-unstable-2026-06-17 -> 0-unstable-2027-01-01
Date: Tue, 07 Jul 2026 22:10:04 +0000
Message-ID: <539394.patch.3f6429b2eaa4@nixpkgs.nixlore.dev>
In-Reply-To: <539394@nixpkgs.nixlore.dev>
References: <539394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539394/commits/3f6429b2eaa4e875c4e89e72252096210a74f03f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-markdownlint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-markdownlint/package.nix b/pkgs/by-name/co/coc-markdownlint/package.nix
index 1a64fe49494e..2a1683ca69de 100644
--- a/pkgs/by-name/co/coc-markdownlint/package.nix
+++ b/pkgs/by-name/co/coc-markdownlint/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage {
   pname = "coc-markdownlint";
-  version = "0-unstable-2026-06-17";
+  version = "0-unstable-2027-01-01";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
     repo = "coc-markdownlint";
-    rev = "56458cb4ffe81f70e23fafef276dc5eaf8e74061";
-    hash = "sha256-FUWJoT8h/Hz8cOUY71TLDYCsWXPxWdT0NNdrhryOlWA=";
+    rev = "1fa44b0be640bcb9424ae6ea0545a3786147bc15";
+    hash = "sha256-JzDu7OvJ+vb9X3N/6irmugO6lC9GUlizkApYvSGcMGg=";
   };
 
-  npmDepsHash = "sha256-MuWfnvRWJXEnIa46WBrnhqKHzPe0TAOWuBOMK3XsxcM=";
+  npmDepsHash = "sha256-3+R6Nu4vcin0NYrT55dpkU2NG6QrZsCz5oEPn9kNdfk=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
