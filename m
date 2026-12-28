From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kool: 3.11.0 -> 3.13.0
Date: Mon, 28 Dec 2026 17:26:04 +0000
Message-ID: <608587.patch.5b49c9a6d534@nixpkgs.nixlore.dev>
In-Reply-To: <608587@nixpkgs.nixlore.dev>
References: <608587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608587/commits/5b49c9a6d5346f38d91e57df4b3402e242e3ea10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kool/package.nix b/pkgs/by-name/ko/kool/package.nix
index da7109e5f121..caf97ac652ab 100644
--- a/pkgs/by-name/ko/kool/package.nix
+++ b/pkgs/by-name/ko/kool/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "kool";
-  version = "3.11.0";
+  version = "3.13.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "kool-dev";
     repo = "kool";
     tag = finalAttrs.version;
-    hash = "sha256-VEAGMBhQ1ptxHIcs1o+AGFpvkcNWB67wYcT5WPxl1Y0=";
+    hash = "sha256-cWpPzlweswzLMaDVCs60dBDfEkUtClYh5GtqT3IPeGM=";
   };
 
-  vendorHash = "sha256-G/XrsaNoTr7ab/CFxGBGe3HTwqcaUD8IPMdV2oOkqyA=";
+  vendorHash = "sha256-5Djmldcz+AC6kKGfDbq81C+Fm7a8QBaZMzBZtHK5J+s=";
 
   ldflags = [
     "-s"
