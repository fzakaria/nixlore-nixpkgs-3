From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipatool: 2.8.1 -> 2.8.3
Date: Tue, 22 Dec 2026 08:43:47 +0000
Message-ID: <605920.patch.4f8950ba043d@nixpkgs.nixlore.dev>
In-Reply-To: <605920@nixpkgs.nixlore.dev>
References: <605920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605920/commits/4f8950ba043d953baebcddf65f1e23ce9b2b6375
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipatool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipatool/package.nix b/pkgs/by-name/ip/ipatool/package.nix
index 66033003be75..49a9ad33702c 100644
--- a/pkgs/by-name/ip/ipatool/package.nix
+++ b/pkgs/by-name/ip/ipatool/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ipatool";
-  version = "2.8.1";
+  version = "2.8.3";
 
   src = fetchFromGitHub {
     owner = "majd";
     repo = "ipatool";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CDDa2QnbXa9RAvjBVmaccKgpq46Ed3LC+ToRjZxhHmY=";
+    hash = "sha256-1yG0mN9SY/pDzolPne3MuZA0IDnRcUdC3LiRb0VyLzc=";
   };
 
-  vendorHash = "sha256-Fb5Zufd/K8a0why62V8ShQR65P/FefRFfde5tYVB4JQ=";
+  vendorHash = "sha256-2gaIwZ592eu0qGIz1bRoiN6r5r9VqrJSrYkt7K+Swbk=";
 
   # Fixes "import lookup disabled by -mod=vendor" for onepassword-sdk-go on macOS
   proxyVendor = true;
