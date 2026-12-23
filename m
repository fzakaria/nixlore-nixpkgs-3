From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] got: 0.131 -> 0.133
Date: Wed, 23 Dec 2026 20:20:52 +0000
Message-ID: <606617.patch.70184657f1ff@nixpkgs.nixlore.dev>
In-Reply-To: <606617@nixpkgs.nixlore.dev>
References: <606617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606617/commits/70184657f1ff95e7c96b5a6472b0781a9ab0960a
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/got/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
index 8d1d91ab77e1..e5d14608abb9 100644
--- a/pkgs/by-name/go/got/package.nix
+++ b/pkgs/by-name/go/got/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "got";
-  version = "0.131";
+  version = "0.133";
 
   src = fetchurl {
     url = "https://gameoftrees.org/releases/portable/got-portable-${finalAttrs.version}.tar.gz";
-    hash = "sha256-fAzeQgH+qjmNHpv4qLtpe7ObLfugWjF9n64g8bGbUfE=";
+    hash = "sha256-UQ3+6rpFWCU+rfMTpIKF2j7MPM6qWsKtKAidE9pCLww=";
   };
 
   nativeBuildInputs = [
