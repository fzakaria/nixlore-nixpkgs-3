From: "koenigmaximilian" <github@koenigmaximilian.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update monero.nix
Date: Sun, 02 Apr 2017 21:23:21 +0000
Message-ID: <24576.patch.901463f9cab4@nixpkgs.nixlore.dev>
In-Reply-To: <24576@nixpkgs.nixlore.dev>
References: <24576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24576/commits/901463f9cab4a09a006f36baa60cf6d130ff03f0
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/blockchain/monero.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/blockchain/monero.nix b/nixos/modules/services/blockchain/monero.nix
index d04f13dbd3c8..599b484be748 100644
--- a/nixos/modules/services/blockchain/monero.nix
+++ b/nixos/modules/services/blockchain/monero.nix
@@ -210,7 +210,7 @@ in
         name = opts.user.default;
         uid = config.ids.uids.${opts.user.default};
         group = opts.group.default;
-        description = opts.user.defaultText;
+        description = opts.user.description;
         home = cfg.dataDir;
         createHome = true;
       });
