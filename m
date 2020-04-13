From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] aa
Date: Mon, 13 Apr 2020 02:33:14 +0000
Message-ID: <85121.patch.14435622da4e@nixpkgs.nixlore.dev>
In-Reply-To: <85121@nixpkgs.nixlore.dev>
References: <85121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85121/commits/14435622da4e0a2f3f1738cd11d86dace4550c97
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 1848204b5891..0b9815b4e94d 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -5920,17 +5920,6 @@ let
     };
   };
 
-  vim-which-key = buildVimPluginFrom2Nix {
-    pname = "vim-which-key";
-    version = "2020-03-16";
-    src = fetchFromGitHub {
-      owner = "liuchengxu";
-      repo = "vim-which-key";
-      rev = "4b70b443ba5838b165f90e26f9ed628d7d05e11d";
-      sha256 = "197rp20hngrq7qdlii0ai4vb81dlilah0q1wlil8hv3qcf4az7qr";
-    };
-  };
-
   vim-wordy = buildVimPluginFrom2Nix {
     pname = "vim-wordy";
     version = "2019-11-22";
