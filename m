From: "Peter Feigl" <peter.feigl@jku.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixing documentation
Date: Fri, 27 Mar 2015 12:13:32 +0000
Message-ID: <7027.patch.3837ef82adbd@nixpkgs.nixlore.dev>
In-Reply-To: <7027@nixpkgs.nixlore.dev>
References: <7027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7027/commits/3837ef82adbd7b7acd79856024a52e37fdbdaff7
X-GitHub-Login: ecraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/apache-httpd/per-server-options.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/per-server-options.nix b/nixos/modules/services/web-servers/apache-httpd/per-server-options.nix
index c2d70085a4ea..9fb25c37f5b1 100644
--- a/nixos/modules/services/web-servers/apache-httpd/per-server-options.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/per-server-options.nix
@@ -59,7 +59,7 @@ with lib;
   sslServerChain = mkOption {
     type = types.path;
     example = "/var/ca.pem";
-    description = "Path to server SSL extra chain file.";
+    description = "Path to server SSL chain file.";
   };
 
   adminAddr = mkOption ({
