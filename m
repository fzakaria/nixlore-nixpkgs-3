From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tbls: 1.97.0 -> 1.98.0
Date: Fri, 25 Dec 2026 12:47:37 +0000
Message-ID: <607203.patch.3b7914c42dde@nixpkgs.nixlore.dev>
In-Reply-To: <607203@nixpkgs.nixlore.dev>
References: <607203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607203/commits/3b7914c42dde0aa9d27682b2a741a8a8c01e08c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tbls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tb/tbls/package.nix b/pkgs/by-name/tb/tbls/package.nix
index a0134613fdc1..d4c9e707ced9 100644
--- a/pkgs/by-name/tb/tbls/package.nix
+++ b/pkgs/by-name/tb/tbls/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tbls";
-  version = "1.97.0";
+  version = "1.98.0";
 
   src = fetchFromGitHub {
     owner = "k1LoW";
     repo = "tbls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LgfHhZQFuHII56Hus+ur46utKcn+zFIdjS19kvhzLjo=";
+    hash = "sha256-xVk+TEZwYFMuTCFaLkli+0vp4MGzW5IuTvZzidFEEtY=";
   };
 
-  vendorHash = "sha256-jbM+Fnsq0z0ac860yYwfdWZYc4XLYV19W46sDNYHh98=";
+  vendorHash = "sha256-Tetl1nor7XJWCsORZ5OnavO7sbq6smKY57aAUY8gcoo=";
 
   excludedPackages = [ "scripts/jsonschema" ];
 
