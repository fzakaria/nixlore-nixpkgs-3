From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] vimPlugins.lazy-nvim: 11.17.5 -> 11.17.6
Date: Thu, 24 Dec 2026 10:41:50 +0000
Message-ID: <606850.patch.a183f9eabc61@nixpkgs.nixlore.dev>
In-Reply-To: <606850@nixpkgs.nixlore.dev>
References: <606850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606850/commits/a183f9eabc617e2ae025c139e6d9485f0807958e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/folke/lazy.nvim/releases/tag/v11.17.6
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index aba0567b56e7..f2a1634c6821 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8785,12 +8785,12 @@ final: prev: {
 
   lazy-nvim = buildVimPlugin {
     pname = "lazy.nvim";
-    version = "11.17.5";
+    version = "11.17.6";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "lazy.nvim";
-      tag = "v11.17.5";
-      hash = "sha256-h5404njTAfqMJFQ3MAr2PWSbV81eS4aIs0cxAXkT0EM=";
+      tag = "v11.17.6";
+      hash = "sha256-mA6GFAr0S/UMaiZmEC1KyRUVfMuBVZJENxVBuQsLXog=";
     };
     meta.homepage = "https://github.com/folke/lazy.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
