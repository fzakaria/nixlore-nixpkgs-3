From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordcraft: 0.21.0 -> 0.22.0
Date: Sat, 26 Dec 2026 21:18:40 +0000
Message-ID: <607773.patch.d218ae1dd77e@nixpkgs.nixlore.dev>
In-Reply-To: <607773@nixpkgs.nixlore.dev>
References: <607773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607773/commits/d218ae1dd77e2aa60ba82d4bcf1e32d62a17a5a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
(cherry picked from commit 521995185213b22901519fed9933175069ab61df)
---
 pkgs/by-name/wo/wordcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/wordcraft/package.nix b/pkgs/by-name/wo/wordcraft/package.nix
index bb100f1cea84..051c29ad8fbb 100644
--- a/pkgs/by-name/wo/wordcraft/package.nix
+++ b/pkgs/by-name/wo/wordcraft/package.nix
@@ -49,7 +49,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wordcraft";
-  version = "0.21.0";
+  version = "0.22.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -65,10 +65,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "wordcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qos4vrmK4DX8ZWrdjS/Y64/DbUxWjj3WgOE62qlUkg8=";
+    hash = "sha256-HDwSACnbaGn5u6m+X6RrKP3XDKxQILS/DZaKz+P7qNY=";
   };
 
-  cargoHash = "sha256-a58tG5ymz3kNeEwjGXchuc43pWskIN+MD/ToOCoy9Rw=";
+  cargoHash = "sha256-dvm8vSzK6OOTZnbhQKbJ/k3VybYAo/L91xcxPJgd8iQ=";
 
   postPatch = ''
     # [[patch.unused]] entries in Cargo.toml (egui forks, hayro) break cargo --offline in the sandbox.
