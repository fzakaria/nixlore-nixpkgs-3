From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just: 1.59.0 -> 1.60.0
Date: Tue, 22 Dec 2026 03:43:16 +0000
Message-ID: <605839.patch.09b915d60684@nixpkgs.nixlore.dev>
In-Reply-To: <605839@nixpkgs.nixlore.dev>
References: <605839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605839/commits/09b915d60684e84b195c22f6510c57d2cb87597a
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/casey/just/compare/1.59.0...1.60.0
Changelog: https://github.com/casey/just/blob/1.60.0/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/ju/just/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
index ff918e2d3ef1..fc1dcad538c0 100644
--- a/pkgs/by-name/ju/just/package.nix
+++ b/pkgs/by-name/ju/just/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "just";
-  version = "1.59.0";
+  version = "1.60.0";
   outputs = [
     "out"
   ]
@@ -35,10 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "casey";
     repo = "just";
     tag = finalAttrs.version;
-    hash = "sha256-3VMa1BhVIstQNg9Vl0WsVwWe9OKoqGywWZvmdWJOiBM=";
+    hash = "sha256-BIMMVZfJhrX+dCiKeP8TJ5OhOkEtdFeFuuGfy5nEU4o=";
   };
 
-  cargoHash = "sha256-eFHruoEJXQdyryoQMH88vfqo3gXfjdFqlcqq2usNPC8=";
+  cargoHash = "sha256-8bbUEL/5+7W0yEj0+AgD+lhou0wih8Lel0mGsLWLGHM=";
 
   nativeBuildInputs = [
     installAgentSkills
