From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/54] vimPlugins.mini-pairs: 0.18.0 -> 0.19.0
Date: Mon, 21 Dec 2026 11:44:44 +0000
Message-ID: <605465.patch.8f1679950886@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/8f1679950886523f169a524f71f0eec0b21a8a67
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nvim-mini/mini.pairs/tree/v0.19.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5db98a9af7cb..c8227b5586e6 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -10548,12 +10548,12 @@ final: prev: {
 
   mini-pairs = buildVimPlugin {
     pname = "mini.pairs";
-    version = "0.18.0";
+    version = "0.19.0";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.pairs";
-      tag = "v0.18.0";
-      hash = "sha256-35ewaDXW5RoQUHns0hVXMw6OTf/BTvKXLd1u/warDSE=";
+      tag = "v0.19.0";
+      hash = "sha256-d3e9MvQ4x9Go4oEO7urObs/9QM+Nc+b2hYdQlJmMIa8=";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.pairs/";
     meta.license = getLicenseFromSpdxId "MIT";
