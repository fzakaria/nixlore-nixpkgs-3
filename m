From: "Isaac Shapira" <fresheyeball@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clever says no default text
Date: Wed, 25 Jul 2018 18:32:29 +0000
Message-ID: <44103.patch.89eb50f11e23@nixpkgs.nixlore.dev>
In-Reply-To: <44103@nixpkgs.nixlore.dev>
References: <44103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44103/commits/89eb50f11e23e15baf709b17bf62e026e668cba1
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/hoogle.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/development/hoogle.nix b/nixos/modules/services/development/hoogle.nix
index c7a77a41d6c6..9f17135a393d 100644
--- a/nixos/modules/services/development/hoogle.nix
+++ b/nixos/modules/services/development/hoogle.nix
@@ -47,8 +47,6 @@ in {
       type = types.string;
       description = "Url for hoogle logo";
       default = "https://hoogle.haskell.org";
-      defaultText = "https://hoogle.haskell.org";
-
     };
 
   };
