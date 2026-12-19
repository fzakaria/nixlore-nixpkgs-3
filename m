From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_lagrange:_2.0.5_=E2=86=92_2.0.7?=
Date: Sat, 19 Dec 2026 08:25:44 +0000
Message-ID: <604571.patch.a8fb343b3bb4@nixpkgs.nixlore.dev>
In-Reply-To: <604571@nixpkgs.nixlore.dev>
References: <604571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604571/commits/a8fb343b3bb450999eae5fc130c018a959ce3979
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lagrange/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lagrange/package.nix b/pkgs/by-name/la/lagrange/package.nix
index 568525b57bfe..466068d67cfe 100644
--- a/pkgs/by-name/la/lagrange/package.nix
+++ b/pkgs/by-name/la/lagrange/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lagrange";
-  version = "2.0.5";
+  version = "2.0.7";
 
   src = fetchFromGitHub {
     owner = "skyjake";
     repo = "lagrange";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ar7vTWk5aIvWh9ZckRG2pTR2OWkX7r+4YsLSpFisLxc=";
+    hash = "sha256-9+YiurpZbGs/cXSTH9VhctOfvgs6GGbUHGp+WeJrvgw=";
   };
 
   nativeBuildInputs = [
