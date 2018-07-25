From: "Isaac Shapira" <fresheyeball@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Infinisil
Date: Wed, 25 Jul 2018 18:32:30 +0000
Message-ID: <44103.patch.fefaf3bbe48b@nixpkgs.nixlore.dev>
In-Reply-To: <44103@nixpkgs.nixlore.dev>
References: <44103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44103/commits/fefaf3bbe48bdc6a9cc3e37444c64f085a7119f8
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/hoogle.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/hoogle.nix b/nixos/modules/services/development/hoogle.nix
index 9f17135a393d..1a98f005602a 100644
--- a/nixos/modules/services/development/hoogle.nix
+++ b/nixos/modules/services/development/hoogle.nix
@@ -44,7 +44,7 @@ in {
     };
 
     home = mkOption {
-      type = types.string;
+      type = types.str;
       description = "Url for hoogle logo";
       default = "https://hoogle.haskell.org";
     };
