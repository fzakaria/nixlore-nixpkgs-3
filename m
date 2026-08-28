From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] vimPlugins.nvim-tree-lua: 1.20.0 -> 1.20.1
Date: Fri, 28 Aug 2026 20:54:38 +0000
Message-ID: <557507.patch.2f5e1b393ba0@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/2f5e1b393ba091a5affd077ae2120873417306f8
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205438.tGTOAp0sfDbwQeYNbTbdrrvTV3QRldZTJRs7L7DsdyQ@z>

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 8fcc08765350..4fbda4441f88 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -14141,12 +14141,12 @@ final: prev: {
 
   nvim-tree-lua = buildVimPlugin {
     pname = "nvim-tree.lua";
-    version = "1.20.0";
+    version = "1.20.1";
     src = fetchFromGitHub {
       owner = "nvim-tree";
       repo = "nvim-tree.lua";
-      tag = "v1.20.0";
-      hash = "sha256-htMQXXNLDvU17DD4wFd0CgHiUIUaC6hCsehR+HIWgy4=";
+      tag = "v1.20.1";
+      hash = "sha256-pzpLTpVQUro4kn9AIZQJfRlMIdQkhcvypHOW/5qmAO4=";
     };
     meta.homepage = "https://github.com/nvim-tree/nvim-tree.lua/";
     meta.license = unfree;
