From: "Alex Whitt" <alexwhitt1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nzbget: Improve wording of `configFile` option
Date: Thu, 29 Nov 2018 15:25:29 +0000
Message-ID: <51235.patch.17f5a5f3e680@nixpkgs.nixlore.dev>
In-Reply-To: <51235@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235/commits/17f5a5f3e6803eb020de94ad517cadc41b11f43b
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nzbget.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index 3df45c3baf92..b9f1ad101d1c 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -32,7 +32,7 @@ in {
       configFile = mkOption {
         type = types.str;
         default = "/var/lib/nzbget/nzbget.conf";
-        description = "Path for NZBGet's config file (if non-existent, the default config template is copied here.)";
+        description = "Path for NZBGet's config file. (If this doesn't exist, the default config template is copied here.)";
       };
     };
   };
