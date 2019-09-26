From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bs1770gain: 0.6.3 -> 0.6.5
Date: Thu, 26 Sep 2019 09:44:11 +0000
Message-ID: <69495.patch.4ff726b34230@nixpkgs.nixlore.dev>
In-Reply-To: <69495@nixpkgs.nixlore.dev>
References: <69495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69495/commits/4ff726b34230faa4e9b5a5b4080c2d67636a9bf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bs1770gain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bs1770gain/default.nix b/pkgs/applications/audio/bs1770gain/default.nix
index 23de0df9a4ba..974a5c40c8a0 100644
--- a/pkgs/applications/audio/bs1770gain/default.nix
+++ b/pkgs/applications/audio/bs1770gain/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bs1770gain";
-  version = "0.6.3";
+  version = "0.6.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/bs1770gain/${pname}-${version}.tar.gz";
-    sha256 = "0pgwnxkzrb040f6fiwr5p0jz60g2k7is5wskrk5m8amxy663nlx5";
+    sha256 = "15nvlh9bg0a52cpg2mii17mlzmxszwivjjalbb4np1v5nj8l5fk6";
   };
 
   buildInputs = [ ffmpeg sox ];
