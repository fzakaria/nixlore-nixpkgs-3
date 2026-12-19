From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_lagrange:_2.0.5_=E2=86=92_2.0.6?=
Date: Sat, 19 Dec 2026 08:25:44 +0000
Message-ID: <604571.patch.aaab08f14429@nixpkgs.nixlore.dev>
In-Reply-To: <604571@nixpkgs.nixlore.dev>
References: <604571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604571/commits/aaab08f144291ffb734bd776f4ee91391f289652
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lagrange/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lagrange/package.nix b/pkgs/by-name/la/lagrange/package.nix
index 568525b57bfe..f87dee6a40a9 100644
--- a/pkgs/by-name/la/lagrange/package.nix
+++ b/pkgs/by-name/la/lagrange/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lagrange";
-  version = "2.0.5";
+  version = "2.0.6";
 
   src = fetchFromGitHub {
     owner = "skyjake";
     repo = "lagrange";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ar7vTWk5aIvWh9ZckRG2pTR2OWkX7r+4YsLSpFisLxc=";
+    hash = "sha256-YERxV4hfCmWSu+MZivyU0YkpqCK5CGpM1pnfBHBXydQ=";
   };
 
   nativeBuildInputs = [
