From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vega-cli: 6.4.2 -> 6.4.3
Date: Mon, 21 Dec 2026 17:59:07 +0000
Message-ID: <605630.patch.c8f07c18b764@nixpkgs.nixlore.dev>
In-Reply-To: <605630@nixpkgs.nixlore.dev>
References: <605630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605630/commits/c8f07c18b7648f0a3ae6a6361a90b8e0cdc79f87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vega-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vega-cli/package.nix b/pkgs/by-name/ve/vega-cli/package.nix
index c2a143395234..d3b3ff7c8722 100644
--- a/pkgs/by-name/ve/vega-cli/package.nix
+++ b/pkgs/by-name/ve/vega-cli/package.nix
@@ -11,13 +11,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "vega-cli";
-  version = "6.4.2";
+  version = "6.4.3";
 
   src = fetchFromGitHub {
     owner = "vega";
     repo = "vega";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0UdLwwRGLcWXVAGP5U838D/aRZ/+yJ3+jl3CwsKupf8=";
+    hash = "sha256-rsDvaOD+FccdGgLHAO4TD4o9+CiwK0d6m7fAXq3qHdo=";
   };
 
   postPatch = ''
@@ -31,7 +31,7 @@ buildNpmPackage (finalAttrs: {
     mv lerna.json.tmp lerna.json
   '';
 
-  npmDepsHash = "sha256-2r2KcX75hVeim9/7rywwJnNnpimB3ropmNRwWH9rF+g=";
+  npmDepsHash = "sha256-G64z2KKL+uyjMjCOLP38KuTJHF+NrmiqNRKgTnZ5cCI=";
 
   npmWorkspace = "vega-cli";
 
