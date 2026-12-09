From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-rust-analyzer: 0-unstable-2026-11-17 -> 0-unstable-2027-01-01
Date: Wed, 09 Dec 2026 06:59:37 +0000
Message-ID: <599715.patch.ae4e9425cb97@nixpkgs.nixlore.dev>
In-Reply-To: <599715@nixpkgs.nixlore.dev>
References: <599715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599715/commits/ae4e9425cb97666f7fc57396041d8063d189bb0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-rust-analyzer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-rust-analyzer/package.nix b/pkgs/by-name/co/coc-rust-analyzer/package.nix
index 7114698769b7..e9c6a5401e9f 100644
--- a/pkgs/by-name/co/coc-rust-analyzer/package.nix
+++ b/pkgs/by-name/co/coc-rust-analyzer/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage {
   pname = "coc-rust-analyzer";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2027-01-01";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
     repo = "coc-rust-analyzer";
-    rev = "1f83ef5cfa13b9e0e3e6bcfdc3ee52b00de463a6";
-    hash = "sha256-z5wcFL57grDE18LUIvL8C2X7xD4MY1wby3yYHxm94qI=";
+    rev = "fed1ad0f90fad63185af024bee11d1260bd03fe7";
+    hash = "sha256-NXqOhOoMpaTnbwr7NHtuRwnXNq7aYHfY3RK5h4jyuXE=";
   };
 
-  npmDepsHash = "sha256-CLS6NyA2q0PDACqp5N/29PhhrxDb/D4aAAWFgmRW/co=";
+  npmDepsHash = "sha256-ww6mo6aCpFOR3qa9rXDW5jDexOmAb0vgIFs0airckrw=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
