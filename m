From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rustus: remove nonexistent ProtectHostUserNamespaces
Date: Tue, 29 Dec 2026 16:36:18 +0000
Message-ID: <609004.patch.a10b2e7848e2@nixpkgs.nixlore.dev>
In-Reply-To: <609004@nixpkgs.nixlore.dev>
References: <609004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609004/commits/a10b2e7848e22366bd5e8d4ef222e4e3b7960803
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229163618.9Sb00jKBE4T1Hgr4SBO5SkUHAsS_uigiOWZpNoIfdkY@z>

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/web-servers/rustus.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/rustus.nix b/nixos/modules/services/web-servers/rustus.nix
index 9ca87bb16bf3..aa05db3fad46 100644
--- a/nixos/modules/services/web-servers/rustus.nix
+++ b/nixos/modules/services/web-servers/rustus.nix
@@ -260,7 +260,6 @@ in
           ProtectKernelTunables = true;
           ProtectKernelLogs = true;
           ProtectControlGroups = true;
-          ProtectHostUserNamespaces = true;
           ProtectClock = true;
           RestrictSUIDSGID = true;
           SystemCallArchitectures = "native";
