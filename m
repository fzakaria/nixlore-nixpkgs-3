From: "Taylor \"Nekroze\" Lawson" <nekroze.lawson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated unifi-controller package to 4.8.15
Date: Tue, 12 Apr 2016 23:25:02 +0000
Message-ID: <14642.patch.5330df89841c@nixpkgs.nixlore.dev>
In-Reply-To: <14642@nixpkgs.nixlore.dev>
References: <14642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14642/commits/5330df89841c313621e2059ca46e7a0ece42fc36
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous version (4.8.14) is no longer available to download.
---
 pkgs/servers/unifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index e683c7f5f0c3..5684704205f1 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "unifi-controller-${version}";
-  version = "4.8.14";
+  version = "4.8.15";
 
   src = fetchurl {
     url = "https://dl.ubnt.com/unifi/${version}/UniFi.unix.zip";
-    sha256 = "2498d898399c4ce636ea62e5e4bb1afdd6146e45d721084fe28a44bfd3dffb11";
+    sha256 = "1p77l2186mw32l59inyd79rpachcs634z891k1vqcwn9gm7a39r2";
   };
 
   buildInputs = [ unzip ];
