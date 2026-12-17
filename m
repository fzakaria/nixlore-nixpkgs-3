From: "wamirez" <wamirez@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labplot: add ngi team
Date: Thu, 17 Dec 2026 12:19:20 +0000
Message-ID: <603661.patch.dd0584a08699@nixpkgs.nixlore.dev>
In-Reply-To: <603661@nixpkgs.nixlore.dev>
References: <603661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603661/commits/dd0584a086993d7146fba1be9a7ad54a38949f6d
X-GitHub-Login: wamirez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Project funded through NGI0 Core: https://nlnet.nl/project/LabPlot/
---
 pkgs/by-name/la/labplot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/labplot/package.nix b/pkgs/by-name/la/labplot/package.nix
index 9f3d92a883c4..d6653ae80ffd 100644
--- a/pkgs/by-name/la/labplot/package.nix
+++ b/pkgs/by-name/la/labplot/package.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl3Plus
       mit
     ];
-    maintainers = [ ];
+    teams = [ lib.teams.ngi ];
     mainProgram = "labplot2";
     platforms = lib.platforms.unix;
   };
