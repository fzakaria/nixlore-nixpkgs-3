From: "Gregor Kleen" <pngwjpgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Infinoted service: fix typo
Date: Thu, 24 Nov 2016 15:17:05 +0000
Message-ID: <20690.patch.fa4d1d08f278@nixpkgs.nixlore.dev>
In-Reply-To: <20690@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690/commits/fa4d1d08f278a7577a9abc03a52387970ce1fbe1
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/infinoted.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
index b53830185bd1..f43f7ddb136c 100644
--- a/nixos/modules/services/editors/infinoted.nix
+++ b/nixos/modules/services/editors/infinoted.nix
@@ -150,7 +150,7 @@ in {
             ${cfg.extraConfig}
             EOF
 
-            install -o ${cfg.user} -g ${cfg.group} -m -0750 -d ${cfg.rootDirectory}
+            install -o ${cfg.user} -g ${cfg.group} -m 0750 -d ${cfg.rootDirectory}
           '';
         };
       };
