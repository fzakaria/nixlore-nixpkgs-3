From: "Tim Shaffer" <tshaffe1@nd.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim: update URL for vimrc
Date: Tue, 13 Jun 2017 17:42:16 +0000
Message-ID: <26559.patch.e973c75d659f@nixpkgs.nixlore.dev>
In-Reply-To: <26559@nixpkgs.nixlore.dev>
References: <26559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26559/commits/e973c75d659f15897191d3e46e06a04744cc7358
X-GitHub-Login: tshaffe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous URL was returning a 404. Adjusting the query parameters fixes
things.
---
 pkgs/applications/editors/vim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index 8c9a725ddd66..98e9a47a7604 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -2,7 +2,7 @@
 # default vimrc
 , vimrc ? fetchurl {
     name = "default-vimrc";
-    url = https://projects.archlinux.org/svntogit/packages.git/plain/trunk/archlinux.vim?h=packages/vim?id=68f6d131750aa778807119e03eed70286a17b1cb;
+    url = https://git.archlinux.org/svntogit/packages.git/plain/trunk/archlinux.vim?id=68f6d131750aa778807119e03eed70286a17b1cb;
     sha256 = "18ifhv5q9prd175q3vxbqf6qyvkk6bc7d2lhqdk0q78i68kv9y0c";
   }
 # apple frameworks
