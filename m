From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgl: 0.60.10 -> 0.60.11
Date: Fri, 01 Jan 2027 15:44:02 +0000
Message-ID: <610199.patch.077e0d576483@nixpkgs.nixlore.dev>
In-Reply-To: <610199@nixpkgs.nixlore.dev>
References: <610199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610199/commits/077e0d57648318bf8274d3134ac56f2768d88227
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cgl/package.nix b/pkgs/by-name/cg/cgl/package.nix
index 40173729709c..5805f0fd5ec3 100644
--- a/pkgs/by-name/cg/cgl/package.nix
+++ b/pkgs/by-name/cg/cgl/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cgl";
-  version = "0.60.10";
+  version = "0.60.11";
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "Cgl";
     rev = "releases/${finalAttrs.version}";
-    hash = "sha256-zkq8pdn4m56sGd3I6xID3M+u7BxVp0S5naKBjqAdeyE=";
+    hash = "sha256-wSUPsZZpgOnBwE9gzXmzisq+/r/uXn8cviCWLxiC4OM=";
   };
 
   nativeBuildInputs = [
