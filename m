From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imv: add version in the package name
Date: Sat, 14 Nov 2015 09:13:04 +0000
Message-ID: <11016.patch.994753322c65@nixpkgs.nixlore.dev>
In-Reply-To: <11016@nixpkgs.nixlore.dev>
References: <11016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11016/commits/994753322c654b755a227d99a6dd5c9ab78682a5
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
index b5d44eb4ccef..462f657f2a7b 100644
--- a/pkgs/applications/graphics/imv/default.nix
+++ b/pkgs/applications/graphics/imv/default.nix
@@ -3,7 +3,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "imv";
+  name = "imv-${version}";
   version = "1.0.0";
 
   src = fetchFromGitHub {
