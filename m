From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] Firewall: A few examples
Date: Thu, 09 Feb 2017 09:59:12 +0000
Message-ID: <22586.patch.7c6b0610c4fa@nixpkgs.nixlore.dev>
In-Reply-To: <22586@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586/commits/7c6b0610c4fa530afaaa36356f77e6c92bcb37bf
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firewall.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index 6182f3016e1b..cd52239b460a 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -547,7 +547,7 @@ in
         sport = mkOption {
           type = types.nullOr types.string;
           default = null;
-          example = null;
+          example = "32219";
           description =
             ''
               Source port of the packet. This might be either an
@@ -578,7 +578,7 @@ in
             '';
         };
       };});
-      default = [];
+      default = [ ];
       description =
         ''
           Additional exceptions in the firewall.
