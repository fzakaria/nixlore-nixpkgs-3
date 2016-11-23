From: "Tristan Helmich" <tristan.helmich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] emby: 3.0.6400 -> 3.0.7100
Date: Wed, 23 Nov 2016 17:16:47 +0000
Message-ID: <20659.patch.7be19b3a8079@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/7be19b3a807963aa94a498686cc2b2bc28aa49f2
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/emby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
index 14c4873beb42..7ce23d5d6b3a 100644
--- a/pkgs/servers/emby/default.nix
+++ b/pkgs/servers/emby/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "emby-${version}";
-  version = "3.0.6400";
+  version = "3.0.7100";
 
   src = fetchurl {
     url = "https://github.com/MediaBrowser/Emby/archive/${version}.tar.gz";
-    sha256 = "08zwqqilfs3y2kjqfan4ya0s9pns6g1pgh6wciabjzv2v2ra9kq3";
+    sha256 = "0fxqk4p8p72bjzlbl8da988xr6bryr1zpvaaf8if6vnclly4vmny";
   };
 
   propagatedBuildInputs = with pkgs; [
