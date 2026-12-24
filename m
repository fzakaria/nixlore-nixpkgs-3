From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] xz: 5.8.4 -> 5.8.5
Date: Thu, 24 Dec 2026 09:42:31 +0000
Message-ID: <606832.patch.a5b4889d6c2c@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/a5b4889d6c2c0f0a1eb2a7f76dcad81660e28062
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094231.3L5DgmpHdEaGegydWG-lzkig3cdFOcsu3MIsek_SXaU@z>

changelog: https://github.com/tukaani-project/xz/releases/tag/v5.8.5
diff: https://github.com/tukaani-project/xz/compare/v5.8.4...v5.8.5

Fixes: GHSA-vhhh-g38j-pr8q, GHSA-6237-3fq8-r2hg, GHSA-jvh7-x64f-69mg
(cherry picked from commit d84688b7dd8a90b5a3e9511e107eec24faec6fe5)
---
 pkgs/by-name/xz/xz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xz/xz/package.nix b/pkgs/by-name/xz/xz/package.nix
index 83a1358cd2c1..fdead19fe398 100644
--- a/pkgs/by-name/xz/xz/package.nix
+++ b/pkgs/by-name/xz/xz/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xz";
-  version = "5.8.4";
+  version = "5.8.5";
 
   src = fetchurl {
     url =
       with finalAttrs;
       "https://github.com/tukaani-project/xz/releases/download/v${version}/xz-${version}.tar.xz";
-    hash = "sha256-TOJAOP1CIeDRO8Gi3npNtW6QuSs791Mh9sFL5z9l3ks=";
+    hash = "sha256-dTsz0gNx/Adl4gJ2Pvd3EACyVfywtzlRz4wrqoa+R9I=";
   };
 
   strictDeps = true;
