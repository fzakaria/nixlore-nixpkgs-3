From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/solanum: fix typo in StateDirectoryMode
Date: Mon, 28 Dec 2026 19:15:23 +0000
Message-ID: <608621.patch.8e4c510c4c59@nixpkgs.nixlore.dev>
In-Reply-To: <608621@nixpkgs.nixlore.dev>
References: <608621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608621/commits/8e4c510c4c59ead2d4bd454c6316a787fb0b7cad
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/networking/solanum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/solanum.nix b/nixos/modules/services/networking/solanum.nix
index d21056a2e9d5..624bec557c2a 100644
--- a/nixos/modules/services/networking/solanum.nix
+++ b/nixos/modules/services/networking/solanum.nix
@@ -121,7 +121,7 @@ in
             DynamicUser = true;
             User = "solanum";
             StateDirectory = "solanum";
-            StateDiectoryMode = "0750";
+            StateDirectoryMode = "0750";
             RuntimeDirectory = "solanum";
             RuntimeDirectoryMode = "0700";
             UMask = "0027";
