From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npm-groovy-lint: 19.0.2 -> 19.0.3
Date: Tue, 29 Dec 2026 17:30:44 +0000
Message-ID: <609032.patch.3bc99aa2fd28@nixpkgs.nixlore.dev>
In-Reply-To: <609032@nixpkgs.nixlore.dev>
References: <609032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609032/commits/3bc99aa2fd28611e3ce4c69a1a0f5cca929f19ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npm-groovy-lint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npm-groovy-lint/package.nix b/pkgs/by-name/np/npm-groovy-lint/package.nix
index a803f694438a..4d644478af3e 100644
--- a/pkgs/by-name/np/npm-groovy-lint/package.nix
+++ b/pkgs/by-name/np/npm-groovy-lint/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "npm-groovy-lint";
-  version = "19.0.2";
+  version = "19.0.3";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -17,10 +17,10 @@ buildNpmPackage (finalAttrs: {
     owner = "nvuillam";
     repo = "npm-groovy-lint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AurNjLM/eG9s7UHxHWBnzDzuebfiCWwNHLxa4//j56I=";
+    hash = "sha256-m3r70wJSfiiQWuVgtK2L9XfvdouyRQc6KfUXHEt6nk0=";
   };
 
-  npmDepsHash = "sha256-/diJDOD7aDZ3UP4leDTY51cdBlKZ83BZBMhRfn42rtQ=";
+  npmDepsHash = "sha256-owvgkOMWlTGq0986xE2dsWB3vfomfAzc0Rk7dBTntBc=";
 
   passthru.updateScript = nix-update-script { };
 
