From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matlab-language-server: 1.3.16 -> 1.3.17
Date: Mon, 14 Dec 2026 20:06:50 +0000
Message-ID: <602459.patch.e9327e802d8e@nixpkgs.nixlore.dev>
In-Reply-To: <602459@nixpkgs.nixlore.dev>
References: <602459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602459/commits/e9327e802d8e0282df0234facc7d98b3ee830d50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matlab-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matlab-language-server/package.nix b/pkgs/by-name/ma/matlab-language-server/package.nix
index c4cbaf9ee781..fcc27916295d 100644
--- a/pkgs/by-name/ma/matlab-language-server/package.nix
+++ b/pkgs/by-name/ma/matlab-language-server/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "matlab-language-server";
-  version = "1.3.16";
+  version = "1.3.17";
 
   src = fetchFromGitHub {
     owner = "mathworks";
     repo = "matlab-language-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Yw3J6N8ICClrj/NdQSBveV0e/GNe2ZYVrjrGGwQNnh4=";
+    hash = "sha256-7oh6JaEBnzODg3Y/gaUoqqQ7LawD/PXvujipgwE8kGU=";
   };
 
-  npmDepsHash = "sha256-ddqgG6416zNwH74d1VsyQRprDWBwrBpnX0AtCfJCMgs=";
+  npmDepsHash = "sha256-Zu2xt6rrpPkR7/yv3b3z+QQumwj/AZCygrYW5fHS8tE=";
 
   npmBuildScript = "package";
 
