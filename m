From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clusterctl: 1.14.4 -> 1.15.1
Date: Wed, 09 Dec 2026 00:43:44 +0000
Message-ID: <599649.patch.bb43ecbcb3b7@nixpkgs.nixlore.dev>
In-Reply-To: <599649@nixpkgs.nixlore.dev>
References: <599649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599649/commits/bb43ecbcb3b75c41bff300cb326c4e8001cff1cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clusterctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clusterctl/package.nix b/pkgs/by-name/cl/clusterctl/package.nix
index 30585313de88..fd75e2e2e083 100644
--- a/pkgs/by-name/cl/clusterctl/package.nix
+++ b/pkgs/by-name/cl/clusterctl/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "clusterctl";
-  version = "1.14.4";
+  version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "cluster-api";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-aZmOWem2J8Txwr++IazF+/b8eh3En8TFW77hXQk5oao=";
+    hash = "sha256-VqOepdfpyg1dwhD80lJ4n/ayEoHB1R8OTL6C7WvY+bo=";
   };
 
-  vendorHash = "sha256-vyoFA/ag8FvirVfS7hwZeKxV/BJXTjJwWxvQvMW8zZE=";
+  vendorHash = "sha256-uDJpX0REI24/Zkp+26oXm2NhljCfl8n/kfTTauekmwA=";
 
   subPackages = [ "cmd/clusterctl" ];
 
