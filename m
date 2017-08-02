From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/42] Even more style
Date: Wed, 02 Aug 2017 15:53:55 +0000
Message-ID: <27875.patch.9504ce970338@nixpkgs.nixlore.dev>
In-Reply-To: <27875@nixpkgs.nixlore.dev>
References: <27875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27875/commits/9504ce9703381239ad1186f85f7747f440389e2b
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewall.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 57506f3c4dc5..6182f3016e1b 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -538,10 +538,10 @@ in
         };
         protocols = mkOption {
           type = types.nullOr (types.listOf (types.enum
-            ["tcp" "udp" "icmp" "udplite" "esp" "ah" "sctp" ]
+            [ "tcp" "udp" "icmp" "udplite" "esp" "ah" "sctp" ]
           ));
           default = null;
-          example = ["tcp"];
+          example = [ "tcp" ];
           description = "Protocol used.";
         };
         sport = mkOption {
@@ -567,7 +567,7 @@ in
             '';
         };
         addressFamily = mkOption {
-          type = types.listOf (types.enum ["ipv4" "ipv6"]);
+          type = types.listOf (types.enum [ "ipv4" "ipv6" ]);
           default = ["ipv4"];
           description =
             ''
