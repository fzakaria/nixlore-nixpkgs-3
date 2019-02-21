From: "Dan Callahan" <dan.callahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digikam: add ffmpeg to buildInputs
Date: Thu, 21 Feb 2019 10:23:35 +0000
Message-ID: <56144.patch.9e1a3b404bef@nixpkgs.nixlore.dev>
In-Reply-To: <56144@nixpkgs.nixlore.dev>
References: <56144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56144/commits/9e1a3b404befafd1d43f33ad77fbd23d3f4a43cd
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 6.0.0, media playback in Digikam requires ffmpeg.
---
 pkgs/applications/graphics/digikam/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
index 7fcdb46e32e9..cc2b955fcc21 100644
--- a/pkgs/applications/graphics/digikam/default.nix
+++ b/pkgs/applications/graphics/digikam/default.nix
@@ -23,6 +23,7 @@
 , boost
 , eigen
 , exiv2
+, ffmpeg
 , flex
 , jasper
 , lcms2
@@ -66,6 +67,7 @@ mkDerivation rec {
     boost
     eigen
     exiv2
+    ffmpeg
     flex
     jasper
     lcms2
