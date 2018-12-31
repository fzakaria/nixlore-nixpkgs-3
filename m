From: "Milan Svoboda" <milan.svoboda@centrum.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim: -> 0.3.2
Date: Mon, 31 Dec 2018 22:18:01 +0000
Message-ID: <53130.patch.4221a1bc3533@nixpkgs.nixlore.dev>
In-Reply-To: <53130@nixpkgs.nixlore.dev>
References: <53130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53130/commits/4221a1bc3533b6b7ae9012cdaec0aea8d3e756d5
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 0138faf38640..766ab4b6ad9f 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -16,8 +16,8 @@ let
     src = fetchFromGitHub {
       owner = "neovim";
       repo = "neovim";
-      rev = "7e97587daec2bc9e5989e4c2b15785d84314debc";
-      sha256 = "0jbgj84409fgd8i0f1k0n84m37wx8k7qpqrf6q3hvkkignnbcldz";
+      rev = "v${version}";
+      sha256 = "0gniick8jbra1xz5nmg9jyxr7dsnbh9n9bcbp7fq3acb2qnrd22y";
     };
 
     enableParallelBuilding = true;
