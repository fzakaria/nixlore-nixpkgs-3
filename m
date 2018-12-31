From: "Milan Svoboda" <milan.svoboda@centrum.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update neovim
Date: Mon, 31 Dec 2018 22:18:00 +0000
Message-ID: <53130.patch.2ef1df5c4253@nixpkgs.nixlore.dev>
In-Reply-To: <53130@nixpkgs.nixlore.dev>
References: <53130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53130/commits/2ef1df5c42538a6166192867e67b78e934c2fa06
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 6690e4c9c1b9..0138faf38640 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -11,13 +11,13 @@ let
 
   neovim = stdenv.mkDerivation rec {
     name = "neovim-unwrapped-${version}";
-    version = "0.3.1";
+    version = "0.3.2";
 
     src = fetchFromGitHub {
       owner = "neovim";
       repo = "neovim";
-      rev = "v${version}";
-      sha256 = "19jy9nr2ffscli6wsysqkdvqvh7sgkkwhzkw3yypfrvg4pj9rl56";
+      rev = "7e97587daec2bc9e5989e4c2b15785d84314debc";
+      sha256 = "0jbgj84409fgd8i0f1k0n84m37wx8k7qpqrf6q3hvkkignnbcldz";
     };
 
     enableParallelBuilding = true;
