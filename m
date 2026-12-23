From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docfd: add kamadorueda to maintainers
Date: Wed, 23 Dec 2026 19:13:50 +0000
Message-ID: <606583.patch.915b18c8dded@nixpkgs.nixlore.dev>
In-Reply-To: <606583@nixpkgs.nixlore.dev>
References: <606583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606583/commits/915b18c8dded3f9d54eb9bb587397a95553e51bf
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/do/docfd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docfd/package.nix b/pkgs/by-name/do/docfd/package.nix
index 2771bf1addae..13fb3aa028cc 100644
--- a/pkgs/by-name/do/docfd/package.nix
+++ b/pkgs/by-name/do/docfd/package.nix
@@ -88,7 +88,7 @@ ocamlPackages.buildDunePackage rec {
     '';
     homepage = "https://github.com/darrenldl/docfd";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.all;
     mainProgram = "docfd";
   };
