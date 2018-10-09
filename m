From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] midisheetmusic: add version to name
Date: Tue, 09 Oct 2018 16:33:42 +0000
Message-ID: <48109.patch.4d88ce447a70@nixpkgs.nixlore.dev>
In-Reply-To: <48109@nixpkgs.nixlore.dev>
References: <48109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48109/commits/4d88ce447a7068c2dcec374913312cd1fe854838
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/midisheetmusic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/midisheetmusic/default.nix b/pkgs/applications/audio/midisheetmusic/default.nix
index 26962ad9cc85..448977e5705b 100644
--- a/pkgs/applications/audio/midisheetmusic/default.nix
+++ b/pkgs/applications/audio/midisheetmusic/default.nix
@@ -5,7 +5,7 @@
 let
   version = "2.6";
 in stdenv.mkDerivation {
-  name = "midisheetmusic";
+  name = "midisheetmusic-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/midisheetmusic/MidiSheetMusic-${version}-linux-src.tar.gz";
