From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] vimPlugins.yazi-nvim: 14.0.2 -> 14.0.3
Date: Fri, 28 Aug 2026 20:54:40 +0000
Message-ID: <557507.patch.876fb82667e1@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/876fb82667e1f7bde5df4143d0d3b7f3c403c44d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205440.CTTtlK3SDdk9qLsBX0pdXuDByhhMpRohWzU3eY5UwAg@z>

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 1ac53f8c5e2c..2edd83b9be9b 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -26418,12 +26418,12 @@ final: prev: {
 
   yazi-nvim = buildVimPlugin {
     pname = "yazi.nvim";
-    version = "14.0.2";
+    version = "14.0.3";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "yazi.nvim";
-      tag = "v14.0.2";
-      hash = "sha256-f+ymPNSEBkloZzgnpn6Zq3jkmuhzH8jPrGZB8tfxs78=";
+      tag = "v14.0.3";
+      hash = "sha256-4udRES8WAEc9R9d5cnBqxQkZBLCDv9TzCJ4ybP313CI=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/mikavilpas/yazi.nvim/";
