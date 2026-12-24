From: "Sam Wilson" <swilson@offchainlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcp-gateway: update license
Date: Thu, 24 Dec 2026 17:29:56 +0000
Message-ID: <606981.patch.684490ddb679@nixpkgs.nixlore.dev>
In-Reply-To: <606981@nixpkgs.nixlore.dev>
References: <606981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606981/commits/684490ddb679d1541b51313dffd58d5abcc6ab59
X-GitHub-Login: SamWilsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-gateway/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-gateway/package.nix b/pkgs/by-name/mc/mcp-gateway/package.nix
index e86dd4fcc80e..f4d6c9c5d2d3 100644
--- a/pkgs/by-name/mc/mcp-gateway/package.nix
+++ b/pkgs/by-name/mc/mcp-gateway/package.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Universal MCP Gateway - Single-port multiplexing with Meta-MCP for ~95% context token savings";
     homepage = "https://github.com/MikkoParkkola/mcp-gateway";
     changelog = "https://github.com/MikkoParkkola/mcp-gateway/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    license = lib.licenses.polyformNoncommercial100;
     maintainers = with lib.maintainers; [ drupol ];
     mainProgram = "mcp-gateway";
   };
