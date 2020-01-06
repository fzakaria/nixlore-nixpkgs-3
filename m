From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vim-plugins: remove unused and empty vundleImpl
Date: Mon, 06 Jan 2020 22:53:36 +0000
Message-ID: <77143.patch.b3c7a5c23963@nixpkgs.nixlore.dev>
In-Reply-To: <77143@nixpkgs.nixlore.dev>
References: <77143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77143/commits/b3c7a5c23963e4e1f4b9798cbcbbbb2cde67a2a5
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/vim-utils.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index ca51cc4bab15..4e10558307eb 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -331,9 +331,6 @@ let
         set packpath+=~/.vim/after
       '');
 
-      # somebody else could provide these implementations
-      vundleImpl = "";
-
       neobundleImpl = "";
 
 
@@ -344,7 +341,6 @@ let
   ${vamImpl}
   ${pathogenImpl}
   ${plugImpl}
-  ${vundleImpl}
   ${neobundleImpl}
   ${nativeImpl}
 
