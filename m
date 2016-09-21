From: "Kevin van Zonneveld" <vanzonneveld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove reference to `riak2`
Date: Wed, 21 Sep 2016 12:35:36 +0000
Message-ID: <18806.patch.6ee89c907c97@nixpkgs.nixlore.dev>
In-Reply-To: <18806@nixpkgs.nixlore.dev>
References: <18806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18806/commits/6ee89c907c976c5e67c215c8c364af132263c640
X-GitHub-Login: kvz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by LnL in IRC, we

> used to have riak and riak2

But this seems no longer the case, hence the example should be updated.
---
 nixos/modules/services/databases/riak.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/riak.nix b/nixos/modules/services/databases/riak.nix
index bee768fa42ae..da8cac5c7ff7 100644
--- a/nixos/modules/services/databases/riak.nix
+++ b/nixos/modules/services/databases/riak.nix
@@ -20,7 +20,7 @@ in
 
       package = mkOption {
         type = types.package;
-        example = literalExample "pkgs.riak2";
+        example = literalExample "pkgs.riak";
         description = ''
           Riak package to use.
         '';
