From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upower: 1.91.5 -> 1.91.6
Date: Tue, 15 Dec 2026 03:16:26 +0000
Message-ID: <602621.patch.204486826080@nixpkgs.nixlore.dev>
In-Reply-To: <602621@nixpkgs.nixlore.dev>
References: <602621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602621/commits/2044868260803e09b533b023437442871e24f126
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1642f41de042a3c90c67a1d4143afc9083e052ed)
---
 pkgs/by-name/up/upower/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upower/package.nix b/pkgs/by-name/up/upower/package.nix
index 62a5d2d229fc..9362d1b6cf0e 100644
--- a/pkgs/by-name/up/upower/package.nix
+++ b/pkgs/by-name/up/upower/package.nix
@@ -35,7 +35,7 @@ assert withDocs -> withIntrospection;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "upower";
-  version = "1.91.5";
+  version = "1.91.6";
 
   outputs = [
     "out"
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "upower";
     repo = "upower";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1ccMs+iA3H0xt9pYKsXV/0zBYjWsvmfqMoJ+/ZJvwDI=";
+    hash = "sha256-HCAg/lixAYpT0usgJfeGeiX8KwtmC23Q99QCy/Qf+3o=";
   };
 
   patches =
