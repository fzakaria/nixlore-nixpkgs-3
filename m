From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottles-unwrapped: 67.12 -> 67.13
Date: Sat, 02 Jan 2027 07:37:58 +0000
Message-ID: <610473.patch.f02f932cb9a4@nixpkgs.nixlore.dev>
In-Reply-To: <610473@nixpkgs.nixlore.dev>
References: <610473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610473/commits/f02f932cb9a432b00054a82b25084758dfdba60c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 413b779dabae..934b3610295d 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -39,13 +39,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bottles-unwrapped";
-  version = "67.12";
+  version = "67.13";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
     tag = finalAttrs.version;
-    hash = "sha256-ypI5SRZW6Vh7Ck+bC2iDbvf0KtxOaF0ThJArnUpIe50=";
+    hash = "sha256-DK4xdFZ6P7cPSS6xF7NAdKQUqlYd08nv5XPe92thwyk=";
   };
 
   patches = [
