From: "Romain Delhommais" <romain@delhommais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wealthfolio: add luuumine as maintainer
Date: Mon, 14 Dec 2026 19:48:22 +0000
Message-ID: <602449.patch.8c95eabe7f0d@nixpkgs.nixlore.dev>
In-Reply-To: <602449@nixpkgs.nixlore.dev>
References: <602449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602449/commits/8c95eabe7f0d4d9f2d11579c95d2fa10f965b1d3
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wealthfolio/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/wealthfolio/package.nix b/pkgs/by-name/we/wealthfolio/package.nix
index 816f382cab57..5302643a4af4 100644
--- a/pkgs/by-name/we/wealthfolio/package.nix
+++ b/pkgs/by-name/we/wealthfolio/package.nix
@@ -93,7 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://wealthfolio.app/";
     license = lib.licenses.agpl3Only;
     mainProgram = "Wealthfolio";
-    maintainers = with lib.maintainers; [ kilianar ];
+    maintainers = with lib.maintainers; [
+      kilianar
+      luuumine
+    ];
     platforms = lib.platforms.linux;
   };
 })
