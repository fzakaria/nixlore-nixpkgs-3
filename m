From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] libretro.melonds: 0-unstable-2026-12-24 -> 0-unstable-2026-12-25
Date: Thu, 31 Dec 2026 19:51:02 +0000
Message-ID: <609932.patch.effabdd5800d@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/effabdd5800d968d149e9f0c431854556a5b580b
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/melonds.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/melonds.nix b/pkgs/by-name/li/libretroPackages/cores/melonds.nix
index f37ca63cffe2..de1e96e74264 100644
--- a/pkgs/by-name/li/libretroPackages/cores/melonds.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/melonds.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "melonds";
-  version = "0-unstable-2026-12-24";
+  version = "0-unstable-2026-12-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "melonds";
-    rev = "77c89bc0bb0e3e01f84336324c55962493ecbe36";
-    hash = "sha256-KrkQAjPtWghJLJnrr7UFDf6D7ZHSOs/1N/veTOaL+yk=";
+    rev = "e67278ed388452bce6d41b54180d26065fd65e21";
+    hash = "sha256-QaPKrQ7Ny2Ru2U6FE9hWGyzgjcnJ/XA0l4em0ubIMEM=";
   };
 
   extraBuildInputs = [
