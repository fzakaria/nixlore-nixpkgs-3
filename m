From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] vimPlugins.coerce-nvim: 5.1.1 -> 6.0.1
Date: Mon, 14 Dec 2026 17:15:57 +0000
Message-ID: <602402.patch.793e30cc8c5c@nixpkgs.nixlore.dev>
In-Reply-To: <602402@nixpkgs.nixlore.dev>
References: <602402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602402/commits/793e30cc8c5cf7acd2d91b9f76b7da210fff952e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gregorias/coerce.nvim/tree/v6.0.1
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b1e2a9bb2862..dfdae076dbfc 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -3723,12 +3723,12 @@ final: prev: {
 
   coerce-nvim = buildVimPlugin {
     pname = "coerce.nvim";
-    version = "5.1.1";
+    version = "6.0.1";
     src = fetchFromGitHub {
       owner = "gregorias";
       repo = "coerce.nvim";
-      tag = "v5.1.1";
-      hash = "sha256-FcLTf48sk6i1dZjS6kRsUXM8oP43Y1Ch8L83BqYERxE=";
+      tag = "v6.0.1";
+      hash = "sha256-KzCvXu6H745Xll2KbrX1uvSo/PdDawJvqOAkPSy4RG8=";
     };
     meta.homepage = "https://github.com/gregorias/coerce.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
