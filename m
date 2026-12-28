From: "Mikey" <michaelmunoka@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update caido-cli version to 0.60.1
Date: Mon, 28 Dec 2026 15:03:32 +0000
Message-ID: <608526.patch.d14e2f02f43e@nixpkgs.nixlore.dev>
In-Reply-To: <608526@nixpkgs.nixlore.dev>
References: <608526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608526/commits/d14e2f02f43e2b7b8ae3225816993d64795eb731
X-GitHub-Login: yada97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caido-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/caido-cli/package.nix b/pkgs/by-name/ca/caido-cli/package.nix
index bf9c1a9fb4ae..3dab6d96708f 100644
--- a/pkgs/by-name/ca/caido-cli/package.nix
+++ b/pkgs/by-name/ca/caido-cli/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "caido-cli";
-  version = "0.57.0";
+  version = "0.60.1";
 
   src = fetchurl (
     {
