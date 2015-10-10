From: "=" <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] added non
Date: Sat, 10 Oct 2015 16:02:08 +0000
Message-ID: <10305.patch.5823f174778d@nixpkgs.nixlore.dev>
In-Reply-To: <10305@nixpkgs.nixlore.dev>
References: <10305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10305/commits/5823f174778d3580aed9bbf4c7199acdeb277fb6
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/non/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/non/default.nix b/pkgs/applications/audio/non/default.nix
index f35108f4f8a0..ba25c8e0e000 100644
--- a/pkgs/applications/audio/non/default.nix
+++ b/pkgs/applications/audio/non/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Lightweight and lightning fast modular Digital Audio Workstation";
     version = "${version}";
-    homepage = "http://non.tuxfamily.org/";
+    homepage = http://non.tuxfamily.org;
     license = stdenv.lib.licenses.lgpl21;
     platforms = stdenv.lib.platforms.linux;
     maintainers = stdenv.lib.maintainers.nico202;
