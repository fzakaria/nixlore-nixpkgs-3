From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helmfile: 1.8.0 -> 1.10.0
Date: Sun, 15 Nov 2026 20:31:25 +0000
Message-ID: <588737.patch.eb58b5cbc2c4@nixpkgs.nixlore.dev>
In-Reply-To: <588737@nixpkgs.nixlore.dev>
References: <588737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588737/commits/eb58b5cbc2c4711117e269adcd92849b8b09d079
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helmfile/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helmfile/package.nix b/pkgs/by-name/he/helmfile/package.nix
index 45b0a4fc6f2c..18ff14f1abef 100644
--- a/pkgs/by-name/he/helmfile/package.nix
+++ b/pkgs/by-name/he/helmfile/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "helmfile";
-  version = "1.8.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "helmfile";
     repo = "helmfile";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-sPzJ/DniVFCY4hrZvLXpvcFFaT7vdTWiwxoqly7hzOs=";
+    hash = "sha256-M8vYiappZZLxX1YKGVsUKOu9wxMoGXBmjpYJuSYLExs=";
   };
 
-  vendorHash = "sha256-bpiIOfh6hvaAS+hcwd4phv8fXwzbdUCYVxZyyejTx8k=";
+  vendorHash = "sha256-j+7ETC8TuyzPKy/N6N8Rkns1xJfOXCflMkfE+cGLgeM=";
 
   proxyVendor = true; # darwin/linux hash mismatch
 
