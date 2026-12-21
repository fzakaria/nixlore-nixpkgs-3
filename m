From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envdiff: 0.2.1 -> 1.1.0
Date: Mon, 21 Dec 2026 22:02:33 +0000
Message-ID: <605734.patch.add1fdf0db10@nixpkgs.nixlore.dev>
In-Reply-To: <605734@nixpkgs.nixlore.dev>
References: <605734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605734/commits/add1fdf0db10daa4ef16c7dd0bf948c162133eb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envdiff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envdiff/package.nix b/pkgs/by-name/en/envdiff/package.nix
index 7bff10a821c7..0c2b85d7e50d 100644
--- a/pkgs/by-name/en/envdiff/package.nix
+++ b/pkgs/by-name/en/envdiff/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "envdiff";
-  version = "0.2.1";
+  version = "1.1.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "GBerghoff";
     repo = "envdiff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0XOUk9C5xOM+4530HoU43yfAnSW/Uw1MMln8DJI/fWc=";
+    hash = "sha256-qCqINti4fzChHbJY3AtjYaOJEOEJiLBCzTnSqoAb53g=";
   };
 
-  vendorHash = "sha256-FQBp6kd/rOKdfleOrfW/gEbyTjGQhdDKhkFvLFFqyq0=";
+  vendorHash = "sha256-PbfqBThOKDTsfU/mAPWbp10Vspzn5wLsU2YkMKFi19Q=";
 
   ldflags = [
     "-s"
