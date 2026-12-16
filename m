From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.27.1 -> 1.28.2
Date: Wed, 16 Dec 2026 14:31:49 +0000
Message-ID: <603219.patch.3b5bf18fdc9d@nixpkgs.nixlore.dev>
In-Reply-To: <603219@nixpkgs.nixlore.dev>
References: <603219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603219/commits/3b5bf18fdc9d7eaebfdbb93e8eaa8d9b69b9e578
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c4ad17ea882c6b3f107f77796cec3a007bf1d8f)
---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index db7aa7edd82d..6fba34ab56af 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -37,7 +37,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.27.1";
+  version = "1.28.2";
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
@@ -45,12 +45,12 @@ buildNpmPackage (finalAttrs: {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-2D9f2sb93c4eTPIH5k/7h6a5uewnha/8N2i2cH7vDiQ=";
+    hash = "sha256-7kTZuG0gH0LEh+cWk59WjpmDQvn8BG+HXaI/mIG9Q38=";
   };
 
   nodejs = nodejs_24;
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-seCi8vqvY/uYD3iVQx5FNxd9AsN6rLNl4ROZ3rbdT0U=";
+  npmDepsHash = "sha256-BDHkiXmObCZ/b70+KyhAbY/k6sz5IUllXhIJ/wD+ci0=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   nativeBuildInputs = [
