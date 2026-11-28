From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcsfuse: 3.11.6 -> 4.1.0
Date: Sat, 28 Nov 2026 17:29:18 +0000
Message-ID: <594648.patch.791e42ba78fe@nixpkgs.nixlore.dev>
In-Reply-To: <594648@nixpkgs.nixlore.dev>
References: <594648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594648/commits/791e42ba78feba3397a332d17c9634ba01c7309f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcsfuse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gc/gcsfuse/package.nix b/pkgs/by-name/gc/gcsfuse/package.nix
index 39513089e195..abc6e36c5612 100644
--- a/pkgs/by-name/gc/gcsfuse/package.nix
+++ b/pkgs/by-name/gc/gcsfuse/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gcsfuse";
-  version = "3.11.6";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "googlecloudplatform";
     repo = "gcsfuse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Py3K5cLtWB6/SwtckbEbH5xjtOdXatFc4BFoKCKn41E=";
+    hash = "sha256-SAN8T4ozc+fQf4Q+I0qr8xG6DZclY5bQLwsGy8gNhW8=";
   };
 
-  vendorHash = "sha256-kEg2U5RCGo0PxFBsSEa5wSnL1K6UsBFWcSpdENxz+58=";
+  vendorHash = "sha256-NGYKJtAt86W7RRWNSagvFcQXf5dXLvXjBHdgS94gMMo=";
 
   subPackages = [
     "."
