From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/networkmanager: '''' -> ""
Date: Sun, 17 Jun 2018 17:04:23 +0000
Message-ID: <42132.patch.3dc937f289c8@nixpkgs.nixlore.dev>
In-Reply-To: <42132@nixpkgs.nixlore.dev>
References: <42132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42132/commits/3dc937f289c81567d431bdbf704ebfbfff9bb524
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index fe18ab3f3876..b6554ef07d4e 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -124,7 +124,7 @@ in {
       
       extraConfig = mkOption {
         type = types.lines;
-        default = '''';
+        default = "";
         description = ''
           Configuration appended to the generated NetworkManager.conf. 
         '';
