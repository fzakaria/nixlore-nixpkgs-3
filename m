From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/57] libcerf: 3.9 -> 3.10
Date: Sat, 26 Dec 2026 21:42:31 +0000
Message-ID: <607782.patch.b41b257899ab@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/b41b257899ab42b58df7d30705c397509b2699c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc4093eae24176048314ced9362c5961f85eb8a7)
---
 pkgs/by-name/li/libcerf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcerf/package.nix b/pkgs/by-name/li/libcerf/package.nix
index 659e681b161f..8f7af8908e49 100644
--- a/pkgs/by-name/li/libcerf/package.nix
+++ b/pkgs/by-name/li/libcerf/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcerf";
-  version = "3.9";
+  version = "3.10";
 
   src = fetchFromGitLab {
     domain = "jugit.fz-juelich.de";
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lib";
     repo = "cerf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MAndsyAZNmSXCJyL6gk/lI/iXxh9bSdpiBVbjA+39K8=";
+    hash = "sha256-ayD8fstuxO04QtqJ57/P3IDn6SQUbaC1Om/4I/RuKrs=";
   };
 
   nativeBuildInputs = [
