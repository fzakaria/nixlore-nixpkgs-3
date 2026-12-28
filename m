From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/h2o: fix typo in CapabilityBoundingSet
Date: Mon, 28 Dec 2026 18:50:59 +0000
Message-ID: <608611.patch.11288ed9ed2b@nixpkgs.nixlore.dev>
In-Reply-To: <608611@nixpkgs.nixlore.dev>
References: <608611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608611/commits/11288ed9ed2b03b9f713d6d2c6eaffc1674e50ca
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/web-servers/h2o/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
index 981531dc2ea7..b16e8a89bd92 100644
--- a/nixos/modules/services/web-servers/h2o/default.nix
+++ b/nixos/modules/services/web-servers/h2o/default.nix
@@ -482,7 +482,7 @@ in
         RemoveIPC = true;
         PrivateMounts = true;
         AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
-        CapabilitiesBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
       };
     };
 
