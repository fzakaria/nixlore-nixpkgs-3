From: "hark" <hark@puscii.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fix url
Date: Thu, 18 Oct 2018 20:43:34 +0000
Message-ID: <48684.patch.c73b67a0d900@nixpkgs.nixlore.dev>
In-Reply-To: <48684@nixpkgs.nixlore.dev>
References: <48684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48684/commits/c73b67a0d90052b2c36d93d84ed4d253831466d6
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/jack-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/jack-tools/default.nix b/pkgs/tools/audio/jack-tools/default.nix
index 5237a25f36dc..65336b4c9ec1 100644
--- a/pkgs/tools/audio/jack-tools/default.nix
+++ b/pkgs/tools/audio/jack-tools/default.nix
@@ -84,7 +84,7 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = http://rd.slavepianos.org/r/d/darcsweb.cgi?r=rju;
+    homepage = http://rohandrape.net/?t=rju;
     description = "jackd utilities";
     license = stdenv.lib.licenses.gpl3;
     maintainers = with stdenv.lib.maintainers; [ hark ];
