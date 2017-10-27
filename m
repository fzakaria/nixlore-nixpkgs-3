From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckmarines: 1.0b => 1.0c
Date: Fri, 27 Oct 2017 22:05:38 +0000
Message-ID: <30877.patch.e0d83c66cf8a@nixpkgs.nixlore.dev>
In-Reply-To: <30877@nixpkgs.nixlore.dev>
References: <30877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30877/commits/e0d83c66cf8a188854965d21cd08137570e72f1f
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/duckmarines/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/duckmarines/default.nix b/pkgs/games/duckmarines/default.nix
index fc4a006a6a9d..b4dca34b11fd 100644
--- a/pkgs/games/duckmarines/default.nix
+++ b/pkgs/games/duckmarines/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "duckmarines";
-  version = "1.0b";
+  version = "1.0c";
 
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/duckmarines.png";
