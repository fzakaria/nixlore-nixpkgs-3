From: "PkmX" <pkmx.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Minor fix to wqy-microhei.ttc path.
Date: Sat, 08 Feb 2014 22:01:28 +0000
Message-ID: <1711.patch.ce28f1bb72c1@nixpkgs.nixlore.dev>
In-Reply-To: <1711@nixpkgs.nixlore.dev>
References: <1711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1711/commits/ce28f1bb72c1d9942504e4b4d2a6ffcb2b7ecde1
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/wqy-microhei/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/wqy-microhei/default.nix b/pkgs/data/fonts/wqy-microhei/default.nix
index fb3bbabf8471..97638cb008c0 100644
--- a/pkgs/data/fonts/wqy-microhei/default.nix
+++ b/pkgs/data/fonts/wqy-microhei/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   installPhase =
     ''
-      install -Dm644 wqy-microhei.ttc $out/share/fonts
+      install -Dm644 wqy-microhei.ttc $out/share/fonts/wqy-microhei.ttc
     '';
 
   meta = {
