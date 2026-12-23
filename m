From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.rangav.vscode-thunder-client: 3.2.7 -> 3.3.0
Date: Wed, 23 Dec 2026 12:47:27 +0000
Message-ID: <606398.patch.53d1e2e28109@nixpkgs.nixlore.dev>
In-Reply-To: <606398@nixpkgs.nixlore.dev>
References: <606398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606398/commits/53d1e2e281095778c395ca94dc53a8fea97a90cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223124727.CaAV-cTlk826SPJCZ0aNuBcI5H3pUDeEaMtwugSFHgo@z>

---
 .../extensions/rangav.vscode-thunder-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
index a4c7d234cf90..62baebf7117f 100644
--- a/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/rangav.vscode-thunder-client/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "vscode-thunder-client";
     publisher = "rangav";
-    version = "3.2.7";
-    hash = "sha256-wFta4RyrQXFWg2LcMWzaEujoj9gT8iZdY3GDXmK3A/M=";
+    version = "3.3.0";
+    hash = "sha256-IQzMizOeBJ4CbnebZsyjdf1kEcJ/nF5jYWecLCIp/Hw=";
   };
 
   meta = {
