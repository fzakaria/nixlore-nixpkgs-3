From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivliostyle: 11.6.0 -> 11.6.1
Date: Thu, 17 Dec 2026 07:15:06 +0000
Message-ID: <603533.patch.3cc56660d384@nixpkgs.nixlore.dev>
In-Reply-To: <603533@nixpkgs.nixlore.dev>
References: <603533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603533/commits/3cc56660d384586d67f4ad574a0bb714533c1641
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5552596e97c9895b45a6b47adbc4c988abede55d)
---
 pkgs/by-name/vi/vivliostyle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivliostyle/package.nix b/pkgs/by-name/vi/vivliostyle/package.nix
index efac6e60d964..c21dad1d3bcc 100644
--- a/pkgs/by-name/vi/vivliostyle/package.nix
+++ b/pkgs/by-name/vi/vivliostyle/package.nix
@@ -24,13 +24,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vivliostyle";
-  version = "11.6.0";
+  version = "11.6.1";
 
   src = fetchFromGitHub {
     owner = "vivliostyle";
     repo = "vivliostyle-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zaQmDi10E742pNwHty1jKtDMVevOr7eHY8dcgmzAS2s=";
+    hash = "sha256-DqaexbJ6C9XY4zXmkpd6xNlbhrUJJvgfWgKs6jRldBw=";
   };
 
   patches = [
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-Um+bfz4n/ocizH2GAXtmXPcj6vNR7fUzS0cU3AgwXmA=";
+    hash = "sha256-6P2xfcqAiEvvYD0go9JxGYKjg8Ebc7YlMS2i2tre4EI=";
   };
 
   nativeBuildInputs = [
