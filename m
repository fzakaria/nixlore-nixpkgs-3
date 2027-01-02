From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-videobridge: 2.3-358-gf8efaa72c -> 2.3-388-g12f06af94
Date: Sat, 02 Jan 2027 02:11:01 +0000
Message-ID: <610398.patch.dde9a2de6f25@nixpkgs.nixlore.dev>
In-Reply-To: <610398@nixpkgs.nixlore.dev>
References: <610398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610398/commits/dde9a2de6f25beb3259e075fd183d2ec3c81a928
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-videobridge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-videobridge/package.nix b/pkgs/by-name/ji/jitsi-videobridge/package.nix
index c1d3adb3cb04..f4f7056d65ab 100644
--- a/pkgs/by-name/ji/jitsi-videobridge/package.nix
+++ b/pkgs/by-name/ji/jitsi-videobridge/package.nix
@@ -12,10 +12,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jitsi-videobridge2";
-  version = "2.3-358-gf8efaa72c";
+  version = "2.3-388-g12f06af94";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jitsi-videobridge2_${finalAttrs.version}-1_all.deb";
-    hash = "sha256-y2noofWCKE+dV5UcwPM24OKrGgtPOWtu2LNXa+pBw4w=";
+    hash = "sha256-IW4Fhp00JDORrG2VjQRlZ8LxvJuJ+3/SgkpvbEUv7Mo=";
   };
 
   dontBuild = true;
