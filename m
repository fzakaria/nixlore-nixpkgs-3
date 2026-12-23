From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwx: 4.7.2 -> 4.8.0
Date: Wed, 23 Dec 2026 05:21:12 +0000
Message-ID: <606281.patch.330be02f2ffd@nixpkgs.nixlore.dev>
In-Reply-To: <606281@nixpkgs.nixlore.dev>
References: <606281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606281/commits/330be02f2ffd490d523f921e6e2fbfafd54af224
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jw/jwx/package.nix b/pkgs/by-name/jw/jwx/package.nix
index d0c9ffaf3aac..d6143e69cc99 100644
--- a/pkgs/by-name/jw/jwx/package.nix
+++ b/pkgs/by-name/jw/jwx/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "jwx";
-  version = "4.7.2";
+  version = "4.8.0";
 
   src = fetchFromGitHub {
     owner = "lestrrat-go";
     repo = "jwx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p/kvoLaYVGUEz4D5zTD8gFRB7Q+jMFsfancK8IomjkU=";
+    hash = "sha256-Dg/TtVUS/lyuc4tmcKffLG67/fxQUPMZLpk4EitSfjE=";
   };
 
-  vendorHash = "sha256-YzL1su+LvXExG1uVToc7Hal6uHLFgFOgh87/CcK58WQ=";
+  vendorHash = "sha256-dssMe/WH3TAeLPFgF2serSNifIG6iL1UXyHGh128nek=";
 
   sourceRoot = "${finalAttrs.src.name}/cmd/jwx";
 
