From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argo-workflows: 4.1.6 -> 4.1.8
Date: Tue, 15 Sep 2026 19:53:22 +0000
Message-ID: <563679.patch.34888fbdc6a6@nixpkgs.nixlore.dev>
In-Reply-To: <563679@nixpkgs.nixlore.dev>
References: <563679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563679/commits/34888fbdc6a60907b6c966d15315f2b2ca13f281
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argo-workflows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
index 5ee7f1213e3d..6b95ae71c9e0 100644
--- a/pkgs/by-name/ar/argo-workflows/package.nix
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "argo-workflows";
-  version = "4.1.6";
+  version = "4.1.8";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-workflows";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HBWtjVJ3aPvus1luNRProRz7lWcDNg0nOsRH31COAJE=";
+    hash = "sha256-WxBgGad3MENU6UTmW/TurbVxXxjCxTDwh9z+DbPZdWM=";
   };
 
-  vendorHash = "sha256-omXobtLJIQWolpt8KwkBg3F0jqP2ntLOht6MaTdgC3Y=";
+  vendorHash = "sha256-x5BI8tJ7IJMvsdasUdlEGepE8rjlucyXc7xOKgi4a5c=";
 
   doCheck = false;
 
