From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hred: 1.5.1 -> 2.0.1
Date: Mon, 21 Dec 2026 20:22:56 +0000
Message-ID: <605693.patch.ff9ece621af3@nixpkgs.nixlore.dev>
In-Reply-To: <605693@nixpkgs.nixlore.dev>
References: <605693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605693/commits/ff9ece621af3fea8cb79d0bb3e71938eb760de3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hr/hred/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hr/hred/package.nix b/pkgs/by-name/hr/hred/package.nix
index 289c4d753a3d..3d0f1892906c 100644
--- a/pkgs/by-name/hr/hred/package.nix
+++ b/pkgs/by-name/hr/hred/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "hred";
-  version = "1.5.1";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "danburzo";
     repo = "hred";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+0+WQRI8rdIMbPN0eBUdsWUMWDCxZhTRLiFo1WRd2xc=";
+    hash = "sha256-klOgJlIeCnOxfqM0DwgggEtue7MQl5Lk03lkfA3Zh4w=";
   };
 
-  npmDepsHash = "sha256-kNNvSxZqN6cDZIG+lvqxgjAVCJUJrCvZThxrur5kozU=";
+  npmDepsHash = "sha256-8GuHCmexLyMwjbWirDE7E559cL/JsOaDulTc+XzDisY=";
 
   dontNpmBuild = true;
 
