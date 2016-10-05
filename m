From: "Andrew Abbott" <mirrexagon@mirrexagon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cava: 0.4.1 -> 0.4.2
Date: Wed, 05 Oct 2016 04:27:54 +0000
Message-ID: <19242.patch.64f7b415be4d@nixpkgs.nixlore.dev>
In-Reply-To: <19242@nixpkgs.nixlore.dev>
References: <19242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19242/commits/64f7b415be4d65ef8056d8141e298d088e4c1a89
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cava/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
index 39ad787c4a14..57107924b618 100644
--- a/pkgs/applications/audio/cava/default.nix
+++ b/pkgs/applications/audio/cava/default.nix
@@ -3,7 +3,7 @@
 
 stdenv.mkDerivation rec {
   name = "cava-${version}";
-  version = "0.4.1";
+  version = "0.4.2";
 
   buildInputs = [
     alsaLib
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "karlstav";
     repo = "cava";
     rev = version;
-    sha256 = "157hw4cn3qjic7ymn5vy67paxmzssc33h1zswx72ss7j6nc8707f";
+    sha256 = "1c5gl8ghmd89f6097rjd2dzrgh1z4i4v9m4vn5wkpnnm68b96yyc";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
