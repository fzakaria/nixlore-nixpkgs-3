From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lark-cli: 1.0.100 -> 1.0.101
Date: Sun, 20 Dec 2026 18:46:30 +0000
Message-ID: <605161.patch.557345b928d1@nixpkgs.nixlore.dev>
In-Reply-To: <605161@nixpkgs.nixlore.dev>
References: <605161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605161/commits/557345b928d1b562a2a1fe07590ac68c858f2ad1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lark-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index c0f8a15ad402..b1085dee2e77 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lark-cli";
-  version = "1.0.100";
+  version = "1.0.101";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "larksuite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MU99dRgey9VtVXfXx1vVVnK2ysk5HEE/65w8hvy2PZI=";
+    hash = "sha256-YsE+l4VKteNZMdx7pblW1itqqrY5M0cZJxvxXg4J0tg=";
   };
 
   vendorHash = "sha256-5ecTHuvSeSUVVC3hI/nzZsRFjl7ppgTY3NHuHB4pojA=";
