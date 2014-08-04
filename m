From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Cleanup: remove annotation
Date: Mon, 04 Aug 2014 14:57:35 +0000
Message-ID: <3460.patch.3fa0fd32210d@nixpkgs.nixlore.dev>
In-Reply-To: <3460@nixpkgs.nixlore.dev>
References: <3460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3460/commits/3fa0fd32210d81d76bd169fd5f51d666b28254fb
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/reverse_proxy_nginx.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/reverse_proxy_nginx.nix b/nixos/modules/services/web-servers/reverse_proxy_nginx.nix
index 8aabe5e9ec31..e9bd86629f4b 100644
--- a/nixos/modules/services/web-servers/reverse_proxy_nginx.nix
+++ b/nixos/modules/services/web-servers/reverse_proxy_nginx.nix
@@ -140,7 +140,6 @@ in
       };
 
       defaultCertificate = mkOption {
-        #default = { certificate = "/root/ssl/default.crt"; key = "/root/ssl/private/default.key"; };
         default = { certificate = ""; key = ""; };
         example = { certificate = "/file/bar.cert"; key = "/file/bar.key"; };
         type = types.attrsOf types.str;
