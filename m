From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yggdrasil: 0.5.15 -> 0.5.16
Date: Sun, 20 Dec 2026 17:18:54 +0000
Message-ID: <605132.patch.9e938b60390f@nixpkgs.nixlore.dev>
In-Reply-To: <605132@nixpkgs.nixlore.dev>
References: <605132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605132/commits/9e938b60390fb85318b5ccce92beafc17e4356f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yg/yggdrasil/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yg/yggdrasil/package.nix b/pkgs/by-name/yg/yggdrasil/package.nix
index a999565c94d4..e6d9bc528143 100644
--- a/pkgs/by-name/yg/yggdrasil/package.nix
+++ b/pkgs/by-name/yg/yggdrasil/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "yggdrasil";
-  version = "0.5.15";
+  version = "0.5.16";
 
   src = fetchFromGitHub {
     owner = "yggdrasil-network";
     repo = "yggdrasil-go";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Z8niRksjOC6ZPx6Ot9QG9R3ZLWIJBTIjwGEa2EvBlg8=";
+    hash = "sha256-yiYKcQ9Nk4kn7sKVcD0mWQiWwRcxFRRRwDjPQZJVtPc=";
   };
 
-  vendorHash = "sha256-pZjyeDNZFpXhFUs50JzBmo46jQv66YghT6OzuOh6eDg=";
+  vendorHash = "sha256-5ztbjSKXSxD0gzokdg/SVJjeocW5/ytcihB1sqC4OTc=";
 
   # These tests require root, but look up the build user before skipping.
   # Sandboxed Darwin build UIDs may have no account database entry.
