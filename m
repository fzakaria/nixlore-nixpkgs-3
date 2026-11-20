From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] foundry: add thesn to maintainers
Date: Fri, 20 Nov 2026 13:16:45 +0000
Message-ID: <590855.patch.e15e865820e9@nixpkgs.nixlore.dev>
In-Reply-To: <590855@nixpkgs.nixlore.dev>
References: <590855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855/commits/e15e865820e9c435a33517a80acb39cd7b19d40f
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/fo/foundry/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
index 6f355bd4f155..cc476763fc60 100644
--- a/pkgs/by-name/fo/foundry/package.nix
+++ b/pkgs/by-name/fo/foundry/package.nix
@@ -114,6 +114,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mitchmindtree
       msanft
       samooyo
+      thesn
     ];
     platforms = lib.platforms.unix;
   };
