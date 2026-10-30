From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyway: 13.3.0 -> 13.15.0
Date: Fri, 30 Oct 2026 22:57:20 +0000
Message-ID: <581173.patch.ea4895f8ecbe@nixpkgs.nixlore.dev>
In-Reply-To: <581173@nixpkgs.nixlore.dev>
References: <581173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581173/commits/ea4895f8ecbebfdf30770ea4ca27bdf7aa1dd72c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flyway/package.nix b/pkgs/by-name/fl/flyway/package.nix
index 512a97b04cfd..018d09d12bea 100644
--- a/pkgs/by-name/fl/flyway/package.nix
+++ b/pkgs/by-name/fl/flyway/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flyway";
-  version = "13.3.0";
+  version = "13.15.0";
   src = fetchurl {
     url = "https://github.com/flyway/flyway/releases/download/flyway-${finalAttrs.version}/flyway-commandline-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-poRj8bywGc4cRqKDeJxB7zPKXUKqHwKTblZQ5Eg+1HY=";
+    sha256 = "sha256-bBbuww/Mmx+fGLIV0l72+PWODRwFfq5A1xlpM8dICZI=";
   };
   nativeBuildInputs = [ makeWrapper ];
   dontBuild = true;
