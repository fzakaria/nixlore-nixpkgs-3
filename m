From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulncheck: 1.4.1 -> 1.4.2
Date: Wed, 23 Dec 2026 17:39:08 +0000
Message-ID: <606558.patch.ca9c73623290@nixpkgs.nixlore.dev>
In-Reply-To: <606558@nixpkgs.nixlore.dev>
References: <606558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606558/commits/ca9c736232907ddb3c9a2fb7b1a2d70152bd8f53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulncheck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vulncheck/package.nix b/pkgs/by-name/vu/vulncheck/package.nix
index f4ed24692da2..f76e854a967f 100644
--- a/pkgs/by-name/vu/vulncheck/package.nix
+++ b/pkgs/by-name/vu/vulncheck/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "vulncheck";
-  version = "1.4.1";
+  version = "1.4.2";
 
   __structuredAttrs = true;
 
@@ -17,12 +17,12 @@ buildGoModule (finalAttrs: {
     owner = "vulncheck-oss";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KlhwAw0FpYsmaBmfA7Y0K62INMBWCKOVMUS9S1/D254=";
+    hash = "sha256-pEOCA9ZUzXRqeR+IZ7ZwREtxYvjks95xMyL2v1Am6RE=";
   };
 
   subPackages = [ "cmd/vulncheck/" ];
 
-  vendorHash = "sha256-kH0a2GN8+vuFO01y/hsl4xaMkUJfAmXDppwVRoCnxXA=";
+  vendorHash = "sha256-skpTd2gp5bO7IKiV+wX+EKBW78rCwiwunQ+001sOLus=";
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
