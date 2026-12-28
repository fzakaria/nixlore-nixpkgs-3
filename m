From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netfoil: fix typo in SystemCallArchitectures
Date: Mon, 28 Dec 2026 18:56:52 +0000
Message-ID: <608612.patch.21860942154a@nixpkgs.nixlore.dev>
In-Reply-To: <608612@nixpkgs.nixlore.dev>
References: <608612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608612/commits/21860942154af6d3ac71fd2ac346b05f66e2c007
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/networking/netfoil.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netfoil.nix b/nixos/modules/services/networking/netfoil.nix
index d98e2a3eab58..aedc085acd5f 100644
--- a/nixos/modules/services/networking/netfoil.nix
+++ b/nixos/modules/services/networking/netfoil.nix
@@ -183,7 +183,7 @@ in
             Slice = "netfoil.slice";
             AmbientCapabilities = "";
             CapabilityBoundingSet = [ ];
-            SystenCallArchitectures = "native";
+            SystemCallArchitectures = "native";
             SystemCallFilter = [
               "@basic-io"
               "@file-system"
