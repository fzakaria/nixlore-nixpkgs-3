From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-fortran: 10.0.0 -> 10.2.0
Date: Fri, 25 Dec 2026 07:05:15 +0000
Message-ID: <607137.patch.e355f3202953@nixpkgs.nixlore.dev>
In-Reply-To: <607137@nixpkgs.nixlore.dev>
References: <607137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607137/commits/e355f320295398750c00c7f4bada2972601f9a4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-fortran/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/js/json-fortran/package.nix b/pkgs/by-name/js/json-fortran/package.nix
index 80dd165d4664..50bbafd24041 100644
--- a/pkgs/by-name/js/json-fortran/package.nix
+++ b/pkgs/by-name/js/json-fortran/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "json-fortran";
-  version = "10.0.0";
+  version = "10.2.0";
 
   src = fetchFromGitHub {
     owner = "jacobwilliams";
     repo = "json-fortran";
     rev = finalAttrs.version;
-    hash = "sha256-XEOcV+UAHYflHzjXDaboZX6xl1UJLYPXM7BhLp67ZH8=";
+    hash = "sha256-BkB+vbGuDH9O0qL6ts9zazOH0a3UtVbvbBfL1aWQE5Q=";
   };
 
   nativeBuildInputs = [
