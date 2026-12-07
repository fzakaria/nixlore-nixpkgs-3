From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildtorrent: add kamadorueda to maintainers
Date: Mon, 07 Dec 2026 21:50:00 +0000
Message-ID: <598949.patch.33abb48e4375@nixpkgs.nixlore.dev>
In-Reply-To: <598949@nixpkgs.nixlore.dev>
References: <598949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598949/commits/33abb48e43754a18b78464e7bc528ce99d330c42
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/bu/buildtorrent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bu/buildtorrent/package.nix b/pkgs/by-name/bu/buildtorrent/package.nix
index 7e620531df8e..abf7388fb90c 100644
--- a/pkgs/by-name/bu/buildtorrent/package.nix
+++ b/pkgs/by-name/bu/buildtorrent/package.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple commandline torrent creator";
     homepage = "https://mathr.co.uk/blog/torrent.html";
     license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.all;
     mainProgram = "buildtorrent";
   };
