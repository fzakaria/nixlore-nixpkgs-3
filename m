From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/frigate: fix preferLocalBuild typo
Date: Fri, 18 Dec 2026 23:23:39 +0000
Message-ID: <604443.patch.607952ffd5a6@nixpkgs.nixlore.dev>
In-Reply-To: <604443@nixpkgs.nixlore.dev>
References: <604443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604443/commits/607952ffd5a62a796b6a92d973f54dd4e2c80c88
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b433f1eb6498a4c1ec3218f06f3eeb914ffd7447)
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
