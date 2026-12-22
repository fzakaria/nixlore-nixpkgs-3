From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty-themes: 0-unstable-2026-12-11 -> 0-unstable-2026-12-21
Date: Tue, 22 Dec 2026 15:23:39 +0000
Message-ID: <606005.patch.b5dd2abd9721@nixpkgs.nixlore.dev>
In-Reply-To: <606005@nixpkgs.nixlore.dev>
References: <606005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606005/commits/b5dd2abd972164aa4d193cb5060f24e93ab39f88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty-themes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kitty-themes/package.nix b/pkgs/by-name/ki/kitty-themes/package.nix
index 1185a9da5d65..e55e56026a41 100644
--- a/pkgs/by-name/ki/kitty-themes/package.nix
+++ b/pkgs/by-name/ki/kitty-themes/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "kitty-themes";
-  version = "0-unstable-2026-12-11";
+  version = "0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = "kitty-themes";
-    rev = "c1402608683cb10ae914ed8b8b54176637ebc8ea";
-    hash = "sha256-wMaykwdI1Gh3U9fPZJxEowweCbXitf2B0dYmp8mZAEE=";
+    rev = "35a6bf9ab534aef3916485fdc586ad87c92f9a93";
+    hash = "sha256-XdN9wmvgRyOVDfL4t8I4lnM5AxmLJKZQ1EBNraeYmK0=";
   };
 
   dontConfigure = true;
