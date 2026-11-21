From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] istioctl: 1.31.3 -> 1.32.2
Date: Sat, 21 Nov 2026 03:39:41 +0000
Message-ID: <591141.patch.c43cac0e4212@nixpkgs.nixlore.dev>
In-Reply-To: <591141@nixpkgs.nixlore.dev>
References: <591141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591141/commits/c43cac0e42124a0671af65aca57df51e07032438
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/istioctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/is/istioctl/package.nix b/pkgs/by-name/is/istioctl/package.nix
index 156b5e9ecc18..9721d6831165 100644
--- a/pkgs/by-name/is/istioctl/package.nix
+++ b/pkgs/by-name/is/istioctl/package.nix
@@ -7,15 +7,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "istioctl";
-  version = "1.31.3";
+  version = "1.32.2";
 
   src = fetchFromGitHub {
     owner = "istio";
     repo = "istio";
     rev = finalAttrs.version;
-    hash = "sha256-AqJXMm865HN0CfQJxDvqIxIYODf/gD+9J/sv+PC3PMU=";
+    hash = "sha256-o10mZLb89wOcwrL4oQE+uUbIZgaU8uw8JAuOzJeZHAc=";
   };
-  vendorHash = "sha256-nyVUca0R16hkcZRGWXD+9wy3BdG+NRrq3po8dbDUSrM=";
+  vendorHash = "sha256-1LnSNap8oa2QqMWJsyfvR5xn2sruvjzpKKWOeC7cVpw=";
 
   nativeBuildInputs = [ installShellFiles ];
 
