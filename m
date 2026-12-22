From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-klipper-exporter: 0.17.0 -> 0.18.0
Date: Tue, 22 Dec 2026 22:05:10 +0000
Message-ID: <606169.patch.dc6081e2da6a@nixpkgs.nixlore.dev>
In-Reply-To: <606169@nixpkgs.nixlore.dev>
References: <606169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606169/commits/dc6081e2da6ae85a8fa64d173688a9cb687e3dca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-klipper-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix b/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
index 1ef45d38dd5c..149d065e26d5 100644
--- a/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-klipper-exporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "prometheus-klipper-exporter";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "scross01";
     repo = "prometheus-klipper-exporter";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ZSr/GhPnBFkEvS3094oDhAv1zt808N019ZcVGf6yO/g=";
+    sha256 = "sha256-Zlw2f2BCFq9PBLy9wBT5/T5XGkP8nwJ/2+lJBfNtrDM=";
   };
 
-  vendorHash = "sha256-7cNuFiCyv8pJc44+luXgzsfMDdEXyI7nEhg41Cp3XvA=";
+  vendorHash = "sha256-xuxHet2vfdfccVcECrTM4k+GfFi5f2t6A9gLUrZntlQ=";
 
   doCheck = true;
 
