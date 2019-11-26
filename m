From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/73] typo
Date: Tue, 26 Nov 2019 03:11:25 +0000
Message-ID: <74242.patch.92709d941f0b@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/92709d941f0b9f1d40360e8189ddff191487f273
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cjs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
index 78be9b1f5b53..505aae97838d 100644
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     # fix cairo bug
     # (python3.withPackages (pp: with pp; [ setproctitle pygobject3 pycairo ]))
     cairo
-    caribou
+    gnome3.caribou
   ];
 
   nativeBuildInputs = [
