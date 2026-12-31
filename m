From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] zitadel: add fraggerfox to maintainers
Date: Thu, 31 Dec 2026 20:53:46 +0000
Message-ID: <609953.patch.a06af58ac281@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/a06af58ac281fb903168bd9a774a7ee4e0a2a1e7
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/zi/zitadel/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index f328f6d3ea1f..e7bce36bc18b 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -207,7 +207,10 @@ buildGoModule rec {
       lib.licenses.mit
     ];
     sourceProvenance = [ lib.sourceTypes.fromSource ];
-    maintainers = [ lib.maintainers.nrabulinski ];
+    maintainers = with lib.maintainers; [
+      fraggerfox
+      nrabulinski
+    ];
     mainProgram = "zitadel";
   };
 }
