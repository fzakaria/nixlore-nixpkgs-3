From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.play: 0-unstable-2026-10-24 -> 0-unstable-2026-12-04
Date: Tue, 15 Dec 2026 17:49:49 +0000
Message-ID: <602881.patch.256c30d15ca1@nixpkgs.nixlore.dev>
In-Reply-To: <602881@nixpkgs.nixlore.dev>
References: <602881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602881/commits/256c30d15ca1064f5a606dff453b28d73282f241
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/play.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/play.nix b/pkgs/by-name/li/libretroPackages/cores/play.nix
index f729941b6c4a..f2fa1233e292 100644
--- a/pkgs/by-name/li/libretroPackages/cores/play.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/play.nix
@@ -14,13 +14,13 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "0-unstable-2026-10-24";
+  version = "0-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "jpd002";
     repo = "Play-";
-    rev = "1f27232772e484bfb79364b751b84f41f4c87481";
-    hash = "sha256-o3hZg9/ip5zKyLUyFtp6u9ydIYC1eiInBUembyh8y1o=";
+    rev = "c15873b58aeaa6ae6dd0e2886b6d4804afa9c76d";
+    hash = "sha256-8Bi7Ae5sV4ZAVXdj4H0FtcVFeqGmuRySv/h7ur3ugT0=";
     fetchSubmodules = true;
   };
 
