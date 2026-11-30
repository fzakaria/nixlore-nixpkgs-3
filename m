From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devbox: 0.22.0 -> 0.23.1
Date: Mon, 30 Nov 2026 01:30:27 +0000
Message-ID: <595319.patch.d6b4e879f56e@nixpkgs.nixlore.dev>
In-Reply-To: <595319@nixpkgs.nixlore.dev>
References: <595319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595319/commits/d6b4e879f56e60f345cd1ecb505c88659027566e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devbox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/devbox/package.nix b/pkgs/by-name/de/devbox/package.nix
index 3b78ea9e98c9..e1fa5089cf40 100644
--- a/pkgs/by-name/de/devbox/package.nix
+++ b/pkgs/by-name/de/devbox/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "devbox";
-  version = "0.22.0";
+  version = "0.23.1";
 
   src = fetchFromGitHub {
     owner = "jetify-com";
     repo = "devbox";
     tag = finalAttrs.version;
-    hash = "sha256-/qXHaUubRCVESbPrnxabdXP/0uUk0DSIUGSsWvKV2S0=";
+    hash = "sha256-vtBDhuVrllKzDjQ2yRHZX+qriCeyvtMhkb9LKi4AOcM=";
   };
 
   ldflags = [
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
   # integration tests want file system access
   doCheck = false;
 
-  vendorHash = "sha256-YrE6OR+21Nwf6EFAJkZk7HSN3t+JzA4TgRNH+ziQYYQ=";
+  vendorHash = "sha256-CHpBwjzjCcYt4A/MP26TbfVxnqxy/w3dIICRwP48X+c=";
 
   nativeBuildInputs = [ installShellFiles ];
 
