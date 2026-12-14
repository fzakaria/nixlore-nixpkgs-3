From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yaziPlugins.kanagawa: 0-unstable-2026-01-02 -> 0-unstable-2026-12-06
Date: Mon, 14 Dec 2026 15:44:15 +0000
Message-ID: <602368.patch.caf6bc7b2f9a@nixpkgs.nixlore.dev>
In-Reply-To: <602368@nixpkgs.nixlore.dev>
References: <602368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602368/commits/caf6bc7b2f9a0ee2e0b05975e2718bab3d21b39d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/dangooddd/kanagawa.yazi/compare/04985d12842b06bdb3ad5f1b3d7abc631059b7f5...cd5d4374f04e77a49587784b2c779a641ed585f9
---
 pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix b/pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix
index 4fc25212cfc2..7241919aba08 100644
--- a/pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/kanagawa/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "kanagawa.yazi";
-  version = "0-unstable-2026-01-02";
+  version = "0-unstable-2026-12-06";
 
   src = fetchFromGitHub {
     owner = "dangooddd";
     repo = "kanagawa.yazi";
-    rev = "04985d12842b06bdb3ad5f1b3d7abc631059b7f5";
-    hash = "sha256-Yz0zRVzmgbrk0m7OkItxIK6W0WkPze/t09pWFgziNrw=";
+    rev = "cd5d4374f04e77a49587784b2c779a641ed585f9";
+    hash = "sha256-nUVAKX2YoBa+gCuMG6uNGA+Pfwq0PJHoQcj9P/xz24I=";
   };
 
   meta = {
