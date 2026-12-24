From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patch2pr: 0.49.0 -> 0.50.0
Date: Thu, 24 Dec 2026 08:35:48 +0000
Message-ID: <606818.patch.aadc0caa12af@nixpkgs.nixlore.dev>
In-Reply-To: <606818@nixpkgs.nixlore.dev>
References: <606818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606818/commits/aadc0caa12af7bfad860ff65e734366942a8ce6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patch2pr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/patch2pr/package.nix b/pkgs/by-name/pa/patch2pr/package.nix
index 6ce093f8e650..df1c898731b9 100644
--- a/pkgs/by-name/pa/patch2pr/package.nix
+++ b/pkgs/by-name/pa/patch2pr/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "patch2pr";
-  version = "0.49.0";
+  version = "0.50.0";
 
   src = fetchFromGitHub {
     owner = "bluekeyes";
     repo = "patch2pr";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-imJ1bCO/NCBr/33e2cg0Ib9D7KIk3f0v/GaBQETJKRs=";
+    hash = "sha256-XdFUeMeHE2xsIWJwx52S50utcqQnyT+JPIifrtttczU=";
   };
 
-  vendorHash = "sha256-Wsrx/tKZBRETUniHxgfwILazn7NaWat1NBzIYhuH0SQ=";
+  vendorHash = "sha256-mFLYhXeY1qLk+cv/2jILIzF/3nC8wiTgVT2Xp8At+R8=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
