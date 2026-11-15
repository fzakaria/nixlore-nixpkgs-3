From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helmfile: 1.8.0 -> 1.9.0
Date: Sun, 15 Nov 2026 20:31:25 +0000
Message-ID: <588737.patch.4ce5c7eaa755@nixpkgs.nixlore.dev>
In-Reply-To: <588737@nixpkgs.nixlore.dev>
References: <588737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588737/commits/4ce5c7eaa755a83ce663f122db4379ced403e2a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helmfile/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helmfile/package.nix b/pkgs/by-name/he/helmfile/package.nix
index 45b0a4fc6f2c..a6e7708695f7 100644
--- a/pkgs/by-name/he/helmfile/package.nix
+++ b/pkgs/by-name/he/helmfile/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "helmfile";
-  version = "1.8.0";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "helmfile";
     repo = "helmfile";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-sPzJ/DniVFCY4hrZvLXpvcFFaT7vdTWiwxoqly7hzOs=";
+    hash = "sha256-DLmOHLLn9+04nfK1ShClw9ftUfZGy5shycQ5+kWyyYE=";
   };
 
-  vendorHash = "sha256-bpiIOfh6hvaAS+hcwd4phv8fXwzbdUCYVxZyyejTx8k=";
+  vendorHash = "sha256-nqCxxd/1LipHmcMNJ5XjFl8oinT8cOuUprvqpbwlFnM=";
 
   proxyVendor = true; # darwin/linux hash mismatch
 
