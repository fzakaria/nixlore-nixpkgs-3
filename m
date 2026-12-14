From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yaziPlugins.starship: 0-unstable-2026-08-17 -> 0-unstable-2026-12-13
Date: Mon, 14 Dec 2026 15:44:14 +0000
Message-ID: <602368.patch.badbd62226f8@nixpkgs.nixlore.dev>
In-Reply-To: <602368@nixpkgs.nixlore.dev>
References: <602368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602368/commits/badbd62226f8fb5f64cdc1538a58f1cfd8268372
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/Rolv-Apneseth/starship.yazi/compare/ea92cf49380466f07231c952b409831e6afd2156...db3526e0b8b104f9278036ceb285211fc7642720
---
 pkgs/by-name/ya/yazi/plugins/starship/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/starship/default.nix b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
index 676bde75486f..f5ed03a286f9 100644
--- a/pkgs/by-name/ya/yazi/plugins/starship/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "starship.yazi";
-  version = "0-unstable-2026-08-17";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "Rolv-Apneseth";
     repo = "starship.yazi";
-    rev = "ea92cf49380466f07231c952b409831e6afd2156";
-    hash = "sha256-Jvoc/7YaOOppu8K2lJaVgiuBIyanRHHjEA6ZvnrFtiQ=";
+    rev = "db3526e0b8b104f9278036ceb285211fc7642720";
+    hash = "sha256-PAcRqv3yiLsTgGYCG6tGYiq+l3HjT8vSKTn1ntDed0Y=";
   };
 
   meta = {
