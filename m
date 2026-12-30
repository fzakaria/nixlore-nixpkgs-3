From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turborepo-remote-cache: 3.0.5 -> 3.0.8
Date: Wed, 30 Dec 2026 05:34:06 +0000
Message-ID: <609296.patch.009cd620dd04@nixpkgs.nixlore.dev>
In-Reply-To: <609296@nixpkgs.nixlore.dev>
References: <609296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609296/commits/009cd620dd04f2cd2bb746aa64fb220d2e42e4c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turborepo-remote-cache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
index 6cf1de672e48..98a3dfd75c66 100644
--- a/pkgs/by-name/tu/turborepo-remote-cache/package.nix
+++ b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
@@ -13,20 +13,20 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "turborepo-remote-cache";
-  version = "3.0.5";
+  version = "3.0.8";
 
   src = fetchFromGitHub {
     owner = "ducktors";
     repo = "turborepo-remote-cache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nT5GUU+uCTjJpoy/tR3LQ9S0T1DogV7W8yen6HW77v4=";
+    hash = "sha256-z0GxMxJi5ofIDkGhiS7rvn9tKtQsFjpVNe+MmsVtVCg=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-v1pU+MnWdBI73vdJfb/h31bYKlM6ZjxoDh4bSjORVSc=";
+    hash = "sha256-sujcWFgJ+goan6B2s/DmVujgfnju5tI7jFL3NZ7lbYg=";
   };
 
   nativeBuildInputs = [
