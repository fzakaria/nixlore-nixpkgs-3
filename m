From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dashy-ui: 4.10.4 -> 4.10.8
Date: Tue, 22 Dec 2026 03:33:04 +0000
Message-ID: <605834.patch.b88e5cdd77e5@nixpkgs.nixlore.dev>
In-Reply-To: <605834@nixpkgs.nixlore.dev>
References: <605834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605834/commits/b88e5cdd77e5043cdd45090416e636e9c31470c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dashy-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
index dcc58d6eab0a..6f840d5d0666 100644
--- a/pkgs/by-name/da/dashy-ui/package.nix
+++ b/pkgs/by-name/da/dashy-ui/package.nix
@@ -17,16 +17,16 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dashy-ui";
-  version = "4.10.4";
+  version = "4.10.8";
   src = fetchFromGitHub {
     owner = "lissy93";
     repo = "dashy";
     tag = finalAttrs.version;
-    hash = "sha256-5GVdWyyotjAOckBXRPQW+OGkYDMiamXuIGijejCpqDA=";
+    hash = "sha256-w/CjYoHkhcUnHEhtsE0OczKE9XTiscz+jH8hbAFj2Qo=";
   };
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-Gp/j6uTP13lyPQ4izGxliuPJnzRtUSHKfhLA6x/vrCY=";
+    hash = "sha256-IgPuegn3qI8pePDGqu4qKFCMCVx77R+V10HpMdQEKmo=";
   };
 
   passthru = {
