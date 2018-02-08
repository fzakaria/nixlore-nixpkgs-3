From: "Hamish Hutchings" <moredhel@aoeu.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Change default group to Traefik
Date: Thu, 08 Feb 2018 20:28:29 +0000
Message-ID: <34749.patch.51770c93d2fa@nixpkgs.nixlore.dev>
In-Reply-To: <34749@nixpkgs.nixlore.dev>
References: <34749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34749/commits/51770c93d2faf27a5534a247b1c3e498aaec61b3
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/traefik.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 2742931bb3c8..4174990f6cd0 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -65,7 +65,7 @@ in {
     };
 
     group = mkOption {
-      default = "docker";
+      default = "traefik";
       type = types.string;
       description = "set the group that traefik runs under";
     };
