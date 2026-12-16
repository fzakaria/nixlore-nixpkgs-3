From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multitail: fix license
Date: Wed, 16 Dec 2026 16:00:05 +0000
Message-ID: <603247.patch.8c29cd983a8a@nixpkgs.nixlore.dev>
In-Reply-To: <603247@nixpkgs.nixlore.dev>
References: <603247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603247/commits/8c29cd983a8a4caa64ca7ee5daba4bb22955474d
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this was either always MIT or upstream force pushed a license
change.

See: https://github.com/folkertvanheusden/multitail/blob/7.1.6/LICENSE
---
 pkgs/by-name/mu/multitail/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multitail/package.nix b/pkgs/by-name/mu/multitail/package.nix
index b914f36324da..ee4d1dfe2f93 100644
--- a/pkgs/by-name/mu/multitail/package.nix
+++ b/pkgs/by-name/mu/multitail/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "tail on steroids";
     maintainers = with lib.maintainers; [ matthiasbeyer ];
     platforms = lib.platforms.unix;
-    license = lib.licenses.asl20;
+    license = lib.licenses.mit;
     mainProgram = "multitail";
   };
 })
