From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing-discovery: 2.1.7 -> 2.2.0
Date: Wed, 16 Dec 2026 20:42:11 +0000
Message-ID: <603402.patch.c9f574a8ce39@nixpkgs.nixlore.dev>
In-Reply-To: <603402@nixpkgs.nixlore.dev>
References: <603402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603402/commits/c9f574a8ce39fdb310ddade3c9285e72c572f450
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 867f7faef4a5bfb356f6ef72ed04bbb9878f42a1)
---
 pkgs/by-name/sy/syncthing/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syncthing/package.nix b/pkgs/by-name/sy/syncthing/package.nix
index eb9151513ac4..a361b877d478 100644
--- a/pkgs/by-name/sy/syncthing/package.nix
+++ b/pkgs/by-name/sy/syncthing/package.nix
@@ -22,16 +22,16 @@ assert builtins.elem target [
 
 buildGoModule (finalAttrs: {
   pname = "syncthing";
-  version = "2.1.7";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "syncthing";
     repo = "syncthing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XJqXWzZ0gePbrXeMpCgwXhYN1Lqco16wmEESJDAhFiA=";
+    hash = "sha256-UgWt6yWsxcZ2gaKIScm7UpPN1kFBmabx2oKrr93UAF8=";
   };
 
-  vendorHash = "sha256-gLbRwLPldH4GRuDu8nmZagBfFzg3FZ7Rpa2nDBRWcZo=";
+  vendorHash = "sha256-iriQ4Z5zWiMVnUSmC6Fs+Jtdr9DcuyVct8MHn9S88EE=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     # Recent versions of macOS seem to require binaries to be signed when
