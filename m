From: "Jonathon Belotti" <jonathon@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] argo: 2.2.1 -> 2.3.0
Date: Fri, 20 Sep 2019 08:31:02 +0000
Message-ID: <69139.patch.83a5561b671d@nixpkgs.nixlore.dev>
In-Reply-To: <69139@nixpkgs.nixlore.dev>
References: <69139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69139/commits/83a5561b671d3ed14c41c60e1b23e61c1e9f9e64
X-GitHub-Login: thundergolfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bump version and sha in default.nix
---
 pkgs/applications/networking/cluster/argo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/argo/default.nix b/pkgs/applications/networking/cluster/argo/default.nix
index 92db34417f47..5275c386aace 100644
--- a/pkgs/applications/networking/cluster/argo/default.nix
+++ b/pkgs/applications/networking/cluster/argo/default.nix
@@ -2,13 +2,13 @@
 
 buildGoPackage rec {
   pname = "argo";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo";
     rev = "v${version}";
-    sha256 = "0x3aizwbqkg2712021wcq4chmwjhw2df702wbr6zd2a2cdypwb67";
+    sha256 = "1m6d3z2fxw447zvm7v9yrmv1nys7051bn0scwgbwhk2vl81xyar6";
   };
 
   goDeps = ./deps.nix;
