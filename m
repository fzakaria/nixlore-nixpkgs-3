From: "Ryan Orendorff" <12442942+ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] cubical agda: removed newline in agda-packages
Date: Sun, 05 Jan 2020 19:13:42 +0000
Message-ID: <76994.patch.84c3076377e6@nixpkgs.nixlore.dev>
In-Reply-To: <76994@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994/commits/84c3076377e6345a41d9e02f2cfc92471b0b6ddc
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/agda-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
index 0be5ade73242..5b5b2d19181c 100644
--- a/pkgs/top-level/agda-packages.nix
+++ b/pkgs/top-level/agda-packages.nix
@@ -23,7 +23,6 @@ let
 
     agda-categories = callPackage ../development/libraries/agda/agda-categories { };
 
-    cubical = callPackage ../development/libraries/agda/cubical {
-    };
+    cubical = callPackage ../development/libraries/agda/cubical { };
   };
 in mkAgdaPackages Agda
