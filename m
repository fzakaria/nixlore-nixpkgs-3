From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] txr: 302 -> 305
Date: Sun, 22 Nov 2026 00:49:35 +0000
Message-ID: <591536.patch.9576827ae125@nixpkgs.nixlore.dev>
In-Reply-To: <591536@nixpkgs.nixlore.dev>
References: <591536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591536/commits/9576827ae125dbbb67dbdbe074399b3392cc0bec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tx/txr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tx/txr/package.nix b/pkgs/by-name/tx/txr/package.nix
index 8951b5160e78..4104dc3da5ac 100644
--- a/pkgs/by-name/tx/txr/package.nix
+++ b/pkgs/by-name/tx/txr/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "txr";
-  version = "302";
+  version = "305";
 
   src = fetchurl {
     url = "https://www.kylheku.com/cgit/txr/snapshot/txr-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-8N4BLtYiGOBJ0Jo5rmqTh1mNjqwSp8LX2dkGwnw271Q=";
+    hash = "sha256-W5/gBf0SVBsYJ94fgTj5GR4K4pl/a9JtElekaWmg+Fw=";
   };
 
   buildInputs = [ libffi ];
