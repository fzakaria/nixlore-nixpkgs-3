From: "Renato Alves" <alves.rjc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update nixos/modules/services/backup/burp.nix
Date: Sat, 20 Oct 2018 23:21:26 +0000
Message-ID: <48762.patch.8fde142acdb8@nixpkgs.nixlore.dev>
In-Reply-To: <48762@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762/commits/8fde142acdb8b2ebed12d3b7b8fa1a303990d566
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/burp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
index 76116b80f1fa..46a64c848c21 100644
--- a/nixos/modules/services/backup/burp.nix
+++ b/nixos/modules/services/backup/burp.nix
@@ -109,7 +109,7 @@ in {
 
       cname = mkOption {
         type = types.str;
-        default = "${config.networking.hostName}-nixos";
+        default = "${config.networking.hostName}";
         description = ''
           Name the client should use to identify itself on the server
         '';
