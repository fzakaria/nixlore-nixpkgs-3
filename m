From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercure: 0.24.2 -> 1.1.8
Date: Thu, 12 Nov 2026 08:57:17 +0000
Message-ID: <587070.patch.7f7e0406a280@nixpkgs.nixlore.dev>
In-Reply-To: <587070@nixpkgs.nixlore.dev>
References: <587070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587070/commits/7f7e0406a280a2d553e904cdf50628de8e8e7033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mercure/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mercure/package.nix b/pkgs/by-name/me/mercure/package.nix
index c84848f43fff..ed184c0b7801 100644
--- a/pkgs/by-name/me/mercure/package.nix
+++ b/pkgs/by-name/me/mercure/package.nix
@@ -9,18 +9,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "mercure";
-  version = "0.24.2";
+  version = "1.1.8";
 
   src = fetchFromGitHub {
     owner = "dunglas";
     repo = "mercure";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pWzj2WTqngVz+ohj7oqXiRmzWjQEZttpmnoHsJ0oO/k=";
+    hash = "sha256-QLaNXhrMpD6gqN//fV81hnayHQtD413m0YhwZ90LCvI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/caddy";
 
-  vendorHash = "sha256-qas5UMEL8FUtWwXTc+4RCNR52bVO20AEl8qp1yEgdJQ=";
+  vendorHash = "sha256-66ix4kDObEnagcJgpgudGC0LourPP+qX1775eJYCcwg=";
 
   subPackages = [ "mercure" ];
   excludedPackages = [ "../cmd/mercure" ];
