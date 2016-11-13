From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim-utils: fix typo
Date: Sun, 13 Nov 2016 12:09:51 +0000
Message-ID: <20380.patch.d6a3aaef89e9@nixpkgs.nixlore.dev>
In-Reply-To: <20380@nixpkgs.nixlore.dev>
References: <20380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20380/commits/d6a3aaef89e9d640a3ba27afff06dcb432853730
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/vim-utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/vim-utils.nix b/pkgs/misc/vim-plugins/vim-utils.nix
index acb5b4fcbe1e..5110897e32aa 100644
--- a/pkgs/misc/vim-plugins/vim-utils.nix
+++ b/pkgs/misc/vim-plugins/vim-utils.nix
@@ -30,7 +30,7 @@ vim-with-plugins in PATH:
       # provide plugin which can be loaded manually:
       { name = "phpCompletion"; tag = "lazy"; }
 
-      # full ducomentation at github.com/MarcWeber/vim-addon-manager
+      # full documentation at github.com/MarcWeber/vim-addon-manager
     ];
 
     # there is a pathogen implementation as well, but its startup is slower and [VAM] has more feature
