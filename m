From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] foundry: add thesn to maintainers
Date: Fri, 20 Nov 2026 13:16:44 +0000
Message-ID: <590855.patch.322139445d60@nixpkgs.nixlore.dev>
In-Reply-To: <590855@nixpkgs.nixlore.dev>
References: <590855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855/commits/322139445d60c5affdf1ee47401ca2ef8aff97d4
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/fo/foundry/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
index 97ad440d4d0b..6c7e7a1206a3 100644
--- a/pkgs/by-name/fo/foundry/package.nix
+++ b/pkgs/by-name/fo/foundry/package.nix
@@ -93,6 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mitchmindtree
       msanft
       samooyo
+      thesn
     ];
     platforms = lib.platforms.unix;
   };
