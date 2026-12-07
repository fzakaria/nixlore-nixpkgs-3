From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mbpoll: add kamadorueda to maintainers
Date: Mon, 07 Dec 2026 21:50:40 +0000
Message-ID: <598957.patch.b3bab3675e7a@nixpkgs.nixlore.dev>
In-Reply-To: <598957@nixpkgs.nixlore.dev>
References: <598957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598957/commits/b3bab3675e7a065707e33f2cddd87e08c893fa88
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/mb/mbpoll/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mb/mbpoll/package.nix b/pkgs/by-name/mb/mbpoll/package.nix
index ef5967c6d666..5d4c72fda84c 100644
--- a/pkgs/by-name/mb/mbpoll/package.nix
+++ b/pkgs/by-name/mb/mbpoll/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Command line utility to communicate with ModBus slave (RTU or TCP)";
     homepage = "https://epsilonrt.fr";
     license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "mbpoll";
     platforms = lib.platforms.linux;
   };
