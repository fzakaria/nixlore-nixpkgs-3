From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] vimPlugins.dropbar-nvim: 14.3.0 -> 14.3.1
Date: Thu, 24 Dec 2026 10:41:54 +0000
Message-ID: <606850.patch.c565f762fbad@nixpkgs.nixlore.dev>
In-Reply-To: <606850@nixpkgs.nixlore.dev>
References: <606850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606850/commits/c565f762fbad671da7aac80bb7ff2b371d549c73
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Bekaboo/dropbar.nvim/releases/tag/v14.3.1
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 8fda0f6c08b1..72b29f607b57 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5518,12 +5518,12 @@ final: prev: {
 
   dropbar-nvim = buildVimPlugin {
     pname = "dropbar.nvim";
-    version = "14.3.0";
+    version = "14.3.1";
     src = fetchFromGitHub {
       owner = "Bekaboo";
       repo = "dropbar.nvim";
-      tag = "v14.3.0";
-      hash = "sha256-1j+92MuUmtXyE6zpxe7nRf9CMeJ9oedy7XUzcOmojaU=";
+      tag = "v14.3.1";
+      hash = "sha256-TO52sw0ue14bm1j95r2QIEkMELZ+GySl/gyvg7kwm5g=";
     };
     meta.homepage = "https://github.com/Bekaboo/dropbar.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
