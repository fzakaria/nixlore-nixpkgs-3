From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfrog-cli: 2.131.0 -> 2.138.1
Date: Sat, 21 Nov 2026 18:51:24 +0000
Message-ID: <591416.patch.327e9ea2b7af@nixpkgs.nixlore.dev>
In-Reply-To: <591416@nixpkgs.nixlore.dev>
References: <591416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591416/commits/327e9ea2b7af8e26a607daed09aa96311088c3d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfrog-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jf/jfrog-cli/package.nix b/pkgs/by-name/jf/jfrog-cli/package.nix
index 24cb8c0f29a8..13b46580e1fd 100644
--- a/pkgs/by-name/jf/jfrog-cli/package.nix
+++ b/pkgs/by-name/jf/jfrog-cli/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "jfrog-cli";
-  version = "2.131.0";
+  version = "2.138.1";
 
   src = fetchFromGitHub {
     owner = "jfrog";
     repo = "jfrog-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QIkw/t0Jf3KFhiqfX7/DQM7SWlBehL4t9g+FrUSvE/A=";
+    hash = "sha256-qwFlUVNOL2e/mGfPgjjsr5wM+a7R7r2xU/NYoRhKD0A=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-w3lzESIioNONI+SfFZ6aLK9jLlgyok6tYzgcqp66k40=";
+  vendorHash = "sha256-eo0XbvI+sgZzWqVr5hC+iRDY5/pTVCXYKf47lRDFTHY=";
 
   checkFlags = "-skip=^(TestReleaseBundle|TestVisibilitySendUsage_RtCurl_E2E)";
 
