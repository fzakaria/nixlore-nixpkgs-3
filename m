From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/frigate: fix preferLocalBuild typo
Date: Fri, 18 Dec 2026 21:48:28 +0000
Message-ID: <604418.patch.b433f1eb6498@nixpkgs.nixlore.dev>
In-Reply-To: <604418@nixpkgs.nixlore.dev>
References: <604418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604418/commits/b433f1eb6498a4c1ec3218f06f3eeb914ffd7447
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 236bb31b842f..86f9123dbff4 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -35,7 +35,7 @@ let
   configFileChecked =
     pkgs.runCommand "frigate-config"
       {
-        preferLocalBuilds = true;
+        preferLocalBuild = true;
       }
       ''
         function error() {
