From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pinchflat: default to pinchflat-ngx
Date: Sat, 19 Dec 2026 04:18:14 +0000
Message-ID: <604511.patch.40ec4aef064b@nixpkgs.nixlore.dev>
In-Reply-To: <604511@nixpkgs.nixlore.dev>
References: <604511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604511/commits/40ec4aef064b5a5b28a321a8150f4fc134615005
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219041814.cschopCWL_msJzjOEc32sA8gKR6EUKYApXfQsW6F4eQ@z>

Assisted-By: OpenAI GPT-6.3 Astra in pi/1.10.0
---
 nixos/modules/services/misc/pinchflat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/pinchflat.nix b/nixos/modules/services/misc/pinchflat.nix
index f71763676c47..cd9c66f775c5 100644
--- a/nixos/modules/services/misc/pinchflat.nix
+++ b/nixos/modules/services/misc/pinchflat.nix
@@ -123,7 +123,7 @@ in
         '';
       };
 
-      package = mkPackageOption pkgs "pinchflat" { };
+      package = mkPackageOption pkgs "pinchflat-ngx" { };
     };
   };
 
