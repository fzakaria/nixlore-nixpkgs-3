From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update nixos/modules/services/backup/burp.nix
Date: Sat, 20 Oct 2018 23:21:23 +0000
Message-ID: <48762.patch.8b9fed8e6209@nixpkgs.nixlore.dev>
In-Reply-To: <48762@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762/commits/8b9fed8e6209ebaafc8649e81e07e5615045936c
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/backup/burp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
index d5a3926e191e..65986bf3fc7b 100644
--- a/nixos/modules/services/backup/burp.nix
+++ b/nixos/modules/services/backup/burp.nix
@@ -250,7 +250,7 @@ in {
       };
 
       status_port = mkOption {
-        type = types.int;
+        type = types.port;
         default = 4972;
         description = ''
           Port used for querying backup and server status
