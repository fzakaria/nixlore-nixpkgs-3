From: "nek0" <nek0@chelnok.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] update openra version
Date: Sun, 30 Sep 2018 01:30:24 +0000
Message-ID: <47545.patch.170f73d8979a@nixpkgs.nixlore.dev>
In-Reply-To: <47545@nixpkgs.nixlore.dev>
References: <47545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47545/commits/170f73d8979a539b5635b77b304fb3e3e4eced06
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
index 069ed900e8f0..25bf5fc90a5c 100644
--- a/pkgs/games/openra/default.nix
+++ b/pkgs/games/openra/default.nix
@@ -5,7 +5,7 @@
 
 stdenv.mkDerivation rec {
   name = "openra-${version}";
-  version = "20180307";
+  version = "20180923";
 
   meta = with stdenv.lib; {
     description = "Real Time Strategy game engine recreating the C&C titles";
