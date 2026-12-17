From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-clangd: 0-unstable-2026-12-01 -> 0-unstable-2026-12-11
Date: Thu, 17 Dec 2026 20:12:13 +0000
Message-ID: <603908.patch.7968020471f1@nixpkgs.nixlore.dev>
In-Reply-To: <603908@nixpkgs.nixlore.dev>
References: <603908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603908/commits/7968020471f1a3b0856bb32a1f92709b3eb91599
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-clangd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-clangd/package.nix b/pkgs/by-name/co/coc-clangd/package.nix
index 29edb171dbc4..380c23acbe36 100644
--- a/pkgs/by-name/co/coc-clangd/package.nix
+++ b/pkgs/by-name/co/coc-clangd/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage {
   pname = "coc-clangd";
-  version = "0-unstable-2026-12-01";
+  version = "0-unstable-2026-12-11";
 
   src = fetchFromGitHub {
     owner = "clangd";
     repo = "coc-clangd";
-    rev = "c923267424744bed7a124f847e463d926554e701";
-    hash = "sha256-T5RnOpSMyoF7eC3grCCjcCHn7TImu3BYNI0XnoFrNf8=";
+    rev = "b74294d526b7f3628c7de91cf936e04ad287a0f9";
+    hash = "sha256-w5+9HBR6R0rNHywjEW/uxIdmeZeplNcKHYp3f++PJCE=";
   };
 
-  npmDepsHash = "sha256-aS7c0nRNuGJij8hx/7HqDh6g5P1NCjjwTTh6qOfRr7E=";
+  npmDepsHash = "sha256-m+u2iNBDYp0ECQf2HIfC0JQUPHEZMBfoO0tIWUn4agM=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
