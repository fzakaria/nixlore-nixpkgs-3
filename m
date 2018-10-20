From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update nixos/modules/services/backup/burp.nix
Date: Sat, 20 Oct 2018 23:21:22 +0000
Message-ID: <48762.patch.f1095f8402fe@nixpkgs.nixlore.dev>
In-Reply-To: <48762@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762/commits/f1095f8402fe3aac313d73a3c1412b7869548565
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/backup/burp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
index ff17e54b751f..d5a3926e191e 100644
--- a/nixos/modules/services/backup/burp.nix
+++ b/nixos/modules/services/backup/burp.nix
@@ -84,7 +84,7 @@ in {
       };
 
       port = mkOption {
-        type = types.int;
+        type = types.port;
         default = 4971;
         description = ''
           Port used for backup communication
