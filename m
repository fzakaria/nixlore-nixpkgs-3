From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland-autoname-workspaces: 1.2.0 -> 1.2.1
Date: Thu, 24 Dec 2026 07:42:39 +0000
Message-ID: <606807.patch.8d997e7540e4@nixpkgs.nixlore.dev>
In-Reply-To: <606807@nixpkgs.nixlore.dev>
References: <606807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606807/commits/8d997e7540e42d852652e29023d29346ee08a0dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix b/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
index 133ce82c5340..b05aa652c9cf 100644
--- a/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
+++ b/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprland-autoname-workspaces";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "hyprland-community";
     repo = "hyprland-autoname-workspaces";
     rev = finalAttrs.version;
-    hash = "sha256-2pRtbzG/kGxucigK/tctCQZttf/QYZoCMnUv+6Hpi7I=";
+    hash = "sha256-hmuM9OlIysIjtZuA/uhTnxxfv4/4iSlokvYZYdhnx6Y=";
   };
 
-  cargoHash = "sha256-91UxBjKSg/fAtiEqvyassIzeZYUc7SYbv5N+WF0vqGM=";
+  cargoHash = "sha256-+WsE5j2tsktgn9kanEQuFA0KXXvZPCURfgAsmBID268=";
 
   doCheck = false;
 
