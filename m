From: "Vanya Klimenko" <v@k60.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/apache-httpd: fix typo in extraConfig description
Date: Fri, 06 Dec 2019 18:49:37 +0000
Message-ID: <75113.patch.125205cd604d@nixpkgs.nixlore.dev>
In-Reply-To: <75113@nixpkgs.nixlore.dev>
References: <75113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75113/commits/125205cd604db0774a06526f7e913a929c347c46
X-GitHub-Login: ksixty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index f5a6051b4b5f..850d3052533a 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -367,7 +367,7 @@ in
         type = types.lines;
         default = "";
         description = ''
-          Cnfiguration lines appended to the generated Apache
+          Configuration lines appended to the generated Apache
           configuration file. Note that this mechanism may not work
           when <option>configFile</option> is overridden.
         '';
