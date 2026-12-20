From: "wamirez" <wamirez@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labplot: add ngi team
Date: Sun, 20 Dec 2026 06:02:20 +0000
Message-ID: <604949.patch.427bb2e2e088@nixpkgs.nixlore.dev>
In-Reply-To: <604949@nixpkgs.nixlore.dev>
References: <604949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604949/commits/427bb2e2e088befcfe4e5045addf7cf37f59b144
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Project funded through NGI0 Core: https://nlnet.nl/project/LabPlot/

(cherry picked from commit dd0584a086993d7146fba1be9a7ad54a38949f6d)
---
 pkgs/by-name/la/labplot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/labplot/package.nix b/pkgs/by-name/la/labplot/package.nix
index 83fb62803d2c..444e0a101066 100644
--- a/pkgs/by-name/la/labplot/package.nix
+++ b/pkgs/by-name/la/labplot/package.nix
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl3Plus
       mit
     ];
-    maintainers = [ ];
+    teams = [ lib.teams.ngi ];
     mainProgram = "labplot2";
     platforms = lib.platforms.unix;
   };
