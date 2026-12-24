From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] vimPlugins.typst-preview-nvim: 1.6.0 -> 1.6.1
Date: Thu, 24 Dec 2026 10:41:56 +0000
Message-ID: <606850.patch.4eaa2a391785@nixpkgs.nixlore.dev>
In-Reply-To: <606850@nixpkgs.nixlore.dev>
References: <606850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606850/commits/4eaa2a3917856139ff1f97557140e15c5057a418
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chomosuke/typst-preview.nvim/releases/tag/v1.6.1
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 22afd0ce55c0..c7da7d4c0faf 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -18856,12 +18856,12 @@ final: prev: {
 
   typst-preview-nvim = buildVimPlugin {
     pname = "typst-preview.nvim";
-    version = "1.6.0";
+    version = "1.6.1";
     src = fetchFromGitHub {
       owner = "chomosuke";
       repo = "typst-preview.nvim";
-      tag = "v1.6.0";
-      hash = "sha256-UTugVfydwGTmf5RomQ0R72Yf6fSz8gGeY/fg51qW454=";
+      tag = "v1.6.1";
+      hash = "sha256-lHiUXKHmQYZeL9UwYSCv9diUsM0r9jLGCzhbdVXbuT8=";
     };
     meta.homepage = "https://github.com/chomosuke/typst-preview.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
