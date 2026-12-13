From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vals: 0.52.0 -> 0.54.0
Date: Sun, 13 Dec 2026 04:34:22 +0000
Message-ID: <601672.patch.3e26844aaef2@nixpkgs.nixlore.dev>
In-Reply-To: <601672@nixpkgs.nixlore.dev>
References: <601672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601672/commits/3e26844aaef2062da32bd1c7203ceb63ac5907f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vals/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vals/package.nix b/pkgs/by-name/va/vals/package.nix
index ce415036db0e..7013064d89f5 100644
--- a/pkgs/by-name/va/vals/package.nix
+++ b/pkgs/by-name/va/vals/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vals";
-  version = "0.52.0";
+  version = "0.54.0";
 
   src = fetchFromGitHub {
     rev = "v${finalAttrs.version}";
     owner = "helmfile";
     repo = "vals";
-    sha256 = "sha256-oFo6i7SH51dJP5pWIzSK3kqzk2S4MSUIvPVDUoq+pZU=";
+    sha256 = "sha256-QBb+hSdTsnrwPkJU04WuErLIXPJjwSN+LN+BNDxWzYw=";
   };
 
-  vendorHash = "sha256-ZHLBxNVRS0Bw/deVXf6E5p11uLN83hprk6ysETKffhc=";
+  vendorHash = "sha256-y8qF3mQ2J7WkLvOExNyStrzEUreCH5sghuRg78ZofeY=";
 
   proxyVendor = true;
 
