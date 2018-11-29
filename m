From: "Alex Whitt" <alexwhitt1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nzbget: improve the description for the `configFile` option
Date: Thu, 29 Nov 2018 15:25:27 +0000
Message-ID: <51235.patch.c8d49754bf26@nixpkgs.nixlore.dev>
In-Reply-To: <51235@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235/commits/c8d49754bf267c2cd01428762363e6d3a6726570
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nzbget.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index 987f1281ed2c..f4d4c98ef57c 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -32,7 +32,7 @@ in {
       configFile = mkOption {
         type = types.str;
         default = "/var/lib/nzbget/nzbget.conf";
-        description = "File path for config file";
+        description = "Path for NZBGet config file";
       };
     };
   };
