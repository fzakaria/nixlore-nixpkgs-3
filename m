From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pint: 0.87.0 -> 0.91.0
Date: Mon, 23 Nov 2026 10:21:37 +0000
Message-ID: <592056.patch.4c85cc9699a3@nixpkgs.nixlore.dev>
In-Reply-To: <592056@nixpkgs.nixlore.dev>
References: <592056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592056/commits/4c85cc9699a304625001603c31dad733fbb7b499
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
index 1a0962ddbfbf..26b26c76e53d 100644
--- a/pkgs/by-name/pi/pint/package.nix
+++ b/pkgs/by-name/pi/pint/package.nix
@@ -14,7 +14,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "pint";
-  version = "0.87.0";
+  version = "0.91.0";
 
   __structuredAttrs = true;
   # required for tests
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     owner = "cloudflare";
     repo = "pint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JPUEseo2J8JcsQ8BqYCh+jtw1p5gt5Av9z041M26rIs=";
+    hash = "sha256-8vDFwghsN5j8tryRYjmkrACnEACKqXyKgva+7YhYeE0=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-BjFX0RWvNQq6BCR24FpIWT2CTJkRK5mkg3kCEInGE2E=";
+  vendorHash = "sha256-ePLTLnK7fUDXpl2tEF/oBbOVvYiYobAz1PkUNYhM5OE=";
 
   ldflags = [
     "-s"
