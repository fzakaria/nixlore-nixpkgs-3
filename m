From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] NixOS Snapper: updated example of configs
Date: Wed, 05 Jul 2017 14:57:01 +0000
Message-ID: <27154.patch.2648be7f5941@nixpkgs.nixlore.dev>
In-Reply-To: <27154@nixpkgs.nixlore.dev>
References: <27154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27154/commits/2648be7f594169bc14dceb7bd4ac5dbcd666456b
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 5cc6cf4f16ee..62b344d11b06 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -45,7 +45,7 @@ in
       default = { };
       example = literalExample {
         "home" = {
-          snapshot = "/home";
+          subvolume = "/home";
           extraConfig = ''
             ALLOW_USERS="alice"
           '';
