From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kool: 3.9.0 -> 3.11.0
Date: Fri, 09 Oct 2026 18:51:37 +0000
Message-ID: <572214.patch.3587a2b0cdd1@nixpkgs.nixlore.dev>
In-Reply-To: <572214@nixpkgs.nixlore.dev>
References: <572214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572214/commits/3587a2b0cdd176127e01ad354a19c545ff0db858
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kool/package.nix b/pkgs/by-name/ko/kool/package.nix
index 12499f5b7964..da7109e5f121 100644
--- a/pkgs/by-name/ko/kool/package.nix
+++ b/pkgs/by-name/ko/kool/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "kool";
-  version = "3.9.0";
+  version = "3.11.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "kool-dev";
     repo = "kool";
     tag = finalAttrs.version;
-    hash = "sha256-YVwxJT97Roi1QaCJ2Kl6VfpxNasbqJ9FmWoY3PPq5aM=";
+    hash = "sha256-VEAGMBhQ1ptxHIcs1o+AGFpvkcNWB67wYcT5WPxl1Y0=";
   };
 
-  vendorHash = "sha256-tJxXtckglVk0U3UEBxk/g6mCtnPVcFf9/CkdLhn4bcI=";
+  vendorHash = "sha256-G/XrsaNoTr7ab/CFxGBGe3HTwqcaUD8IPMdV2oOkqyA=";
 
   ldflags = [
     "-s"
