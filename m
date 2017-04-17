From: "Daan Sprenkels" <hello@dsprenkels.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpDris2: 0.6 -> 0.7
Date: Mon, 17 Apr 2017 22:17:04 +0000
Message-ID: <24977.patch.0479e68db923@nixpkgs.nixlore.dev>
In-Reply-To: <24977@nixpkgs.nixlore.dev>
References: <24977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24977/commits/0479e68db923a92aa851a965239b9e9b4a2f6f80
X-GitHub-Login: dsprenkels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/mpdris2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/mpdris2/default.nix b/pkgs/tools/audio/mpdris2/default.nix
index 9378585d8b2f..fd9cf2bacbfa 100644
--- a/pkgs/tools/audio/mpdris2/default.nix
+++ b/pkgs/tools/audio/mpdris2/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   name = "mpDris2";
-  version = "0.6";
+  version = "0.7";
 
   src = fetchurl {
     url = "https://github.com/eonpatapon/${name}/archive/${version}.tar.gz";
-    sha256 = "0zdmamj2ldhr6y3s464w8y2x3yizda784jnlrg3j3myfabssisvz";
+    sha256 = "095swrjw59lh8qiwmjjjdbxl9587axilkj4mh2sx5m0kiq929z21";
   };
 
   preConfigure = ''
