From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] vimPlugins.koda-nvim: 2.11.0 -> 2.12.0
Date: Mon, 28 Dec 2026 11:33:12 +0000
Message-ID: <608427.patch.1501683d91cc@nixpkgs.nixlore.dev>
In-Reply-To: <608427@nixpkgs.nixlore.dev>
References: <608427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608427/commits/1501683d91ccf2ee3e9be06157be0a94cee1fac8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/oskarnurm/koda.nvim/releases/tag/v2.12.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f3a6017b5a87..889aa5a65437 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8673,12 +8673,12 @@ final: prev: {
 
   koda-nvim = buildVimPlugin {
     pname = "koda.nvim";
-    version = "2.11.0";
+    version = "2.12.0";
     src = fetchFromGitHub {
       owner = "oskarnurm";
       repo = "koda.nvim";
-      tag = "v2.11.0";
-      hash = "sha256-OiWW7c+cd/MioepNN40pFO3hTAm9ov80I1mVYmTW428=";
+      tag = "v2.12.0";
+      hash = "sha256-qftTFQhVHqq12VXi4pEV6OejsRSjQqdk9SKdd9qoVQg=";
     };
     meta.homepage = "https://github.com/oskarnurm/koda.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
