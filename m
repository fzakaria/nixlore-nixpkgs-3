From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: 0.14.1 -> 0.14.3
Date: Wed, 23 Dec 2026 11:42:25 +0000
Message-ID: <606374.patch.82c52cb7334c@nixpkgs.nixlore.dev>
In-Reply-To: <606374@nixpkgs.nixlore.dev>
References: <606374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606374/commits/82c52cb7334c9e0405ba0d05ee3ed903c8ae3cc3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 07116afc69f6..787d7793bd95 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -8,13 +8,13 @@
 }:
 let
   pname = "open-webui";
-  version = "0.14.1";
+  version = "0.14.3";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-/IK67evmZbD0R9isf3B8T1B54OPb8uJM7X81e1fM2EA=";
+    hash = "sha256-GQe3ETy15YefcNu089zRIjszoBKFA+9jK5j6guLluqg=";
   };
 
   python3Packages' = python3Packages.overrideScope (
@@ -39,7 +39,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-TnGdCKdTCToszY18SaTpBWzu9NBM/HaMDLV8IDo88ws=";
+    npmDepsHash = "sha256-DWLDQTBPL2ndsWDJP25hYieG1Y1DkQCvJU1T83aF4K8=";
 
     npmFlags = [ "--force" ];
 
