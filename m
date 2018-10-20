From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update nixos/modules/services/backup/burp.nix
Date: Sat, 20 Oct 2018 23:21:25 +0000
Message-ID: <48762.patch.5e451d08f420@nixpkgs.nixlore.dev>
In-Reply-To: <48762@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762/commits/5e451d08f420455417a7c1016265da7c78bf6579
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/backup/burp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
index 2d1dc789ba4a..76116b80f1fa 100644
--- a/nixos/modules/services/backup/burp.nix
+++ b/nixos/modules/services/backup/burp.nix
@@ -92,7 +92,7 @@ in {
       };
 
       status_port = mkOption {
-        type = types.int;
+        type = types.port;
         default = 4972;
         description = ''
           Port used for querying backup and server status
