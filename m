From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aliyun-cli: 3.5.2 -> 3.7.0
Date: Thu, 05 Nov 2026 18:04:09 +0000
Message-ID: <583708.patch.9f9433c5d854@nixpkgs.nixlore.dev>
In-Reply-To: <583708@nixpkgs.nixlore.dev>
References: <583708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583708/commits/9f9433c5d8542581c87465eadc16dfec3dc267b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aliyun-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
index 99ebe0e71d0c..3e96bff811bf 100644
--- a/pkgs/by-name/al/aliyun-cli/package.nix
+++ b/pkgs/by-name/al/aliyun-cli/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "aliyun-cli";
-  version = "3.5.2";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "aliyun";
     repo = "aliyun-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZvHldYiUNNNIoEdoJvqUSs2ZLQAIm5Mt9/EMxbMM/2A=";
+    hash = "sha256-Kx640hiO1l1EyK7dfYnWMdNtRVXEIxSl4fApKtegB1E=";
     fetchSubmodules = true;
   };
 
-  vendorHash = "sha256-xxbA3fpOetotYcmc3ntRqYkCyHRTzqupCoPm/8FYW1Y=";
+  vendorHash = "sha256-vFXFaP5I1CaJ9MN7KrqqmcIH+kZlNH5EZWAwwd9dQoE=";
 
   subPackages = [ "main" ];
 
