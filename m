From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] vimPlugins.LazyVim: 16.0.3 -> 16.1.0
Date: Thu, 24 Dec 2026 10:41:51 +0000
Message-ID: <606850.patch.ef49f475e78f@nixpkgs.nixlore.dev>
In-Reply-To: <606850@nixpkgs.nixlore.dev>
References: <606850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606850/commits/ef49f475e78fd510d8351c75ad0134e2b6aa04c0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/LazyVim/LazyVim/releases/tag/v16.1.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index f2a1634c6821..75b9f387f56e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -222,12 +222,12 @@ final: prev: {
 
   LazyVim = buildVimPlugin {
     pname = "LazyVim";
-    version = "16.0.3";
+    version = "16.1.0";
     src = fetchFromGitHub {
       owner = "LazyVim";
       repo = "LazyVim";
-      tag = "v16.0.3";
-      hash = "sha256-BjvLQfbcv3Pjxa0n+/vcKqus7b6c/dHpbZqKLFxIF0s=";
+      tag = "v16.1.0";
+      hash = "sha256-LQG4BUogegxKRJBE0YXPoSL+qq5LpQTrJs2fLrC8I/w=";
     };
     meta.homepage = "https://github.com/LazyVim/LazyVim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
