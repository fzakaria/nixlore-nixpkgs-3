From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/54] vimPlugins.atlas-nvim: 0.9.1 -> 0.9.2
Date: Mon, 21 Dec 2026 11:44:05 +0000
Message-ID: <605465.patch.d5692435974d@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/d5692435974dae2cf7206a9f736ab2fcffaca3ac
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/emrearmagan/atlas.nvim/releases/tag/0.9.2
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e37826c97c3d..2abab9565bfa 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1289,12 +1289,12 @@ final: prev: {
 
   atlas-nvim = buildVimPlugin {
     pname = "atlas.nvim";
-    version = "0.9.1";
+    version = "0.9.2";
     src = fetchFromGitHub {
       owner = "emrearmagan";
       repo = "atlas.nvim";
-      tag = "0.9.1";
-      hash = "sha256-4tnfLS3xs1OzHbWjW53I6Ad+dqhgY22D3IIIjypOPGE=";
+      tag = "0.9.2";
+      hash = "sha256-rcWtaMrn0auT+pSJIxhJYjrHWjOFzt+Ht/IZSVtqrfQ=";
     };
     meta.homepage = "https://github.com/emrearmagan/atlas.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
