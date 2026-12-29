From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tusd: remove nonexistent ProtectHostUserNamespaces
Date: Tue, 29 Dec 2026 16:36:19 +0000
Message-ID: <609004.patch.17fe7f118587@nixpkgs.nixlore.dev>
In-Reply-To: <609004@nixpkgs.nixlore.dev>
References: <609004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609004/commits/17fe7f118587589b476bfe0a4766fd6233c30a3b
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229163619.b-EKt_TgEfoeaJrbmU1NG2Lo091micbmA-9x4xOXdxI@z>

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/web-servers/tusd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/tusd.nix b/nixos/modules/services/web-servers/tusd.nix
index 4c81491b1f2f..52b0104eba93 100644
--- a/nixos/modules/services/web-servers/tusd.nix
+++ b/nixos/modules/services/web-servers/tusd.nix
@@ -146,7 +146,6 @@ in
         LockPersonality = true;
         ProtectClock = true;
         ProtectControlGroups = true;
-        ProtectHostUserNamespaces = true;
         ProtectKernelLogs = true;
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
