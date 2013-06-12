From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Use slic3r-0.9.10-dev. 0.9.9 is broken with Perl 5.16.
Date: Wed, 12 Jun 2013 20:09:31 +0000
Message-ID: <614.patch.dd621a318341@nixpkgs.nixlore.dev>
In-Reply-To: <614@nixpkgs.nixlore.dev>
References: <614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/614/commits/dd621a318341a64ff1f264cb814f48dc7efe7c68
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/misc/slic3r/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
index 6291b1347822..1acc206a5bea 100644
--- a/pkgs/applications/misc/slic3r/default.nix
+++ b/pkgs/applications/misc/slic3r/default.nix
@@ -17,11 +17,11 @@ let
   ];
 in
 stdenv.mkDerivation {
-  name = "slic3r-0.9.9";
+  name = "slic3r-0.9.10-dev";
 
   src = fetchgit {
     url = "git://github.com/alexrj/Slic3r";
-    rev = "0.9.9";
+    rev = "855ba9033262416de2ae9e27f55a21738ef5d70f";
     sha256 = "ebef71283189df82ca0acc69a42ec7b3d54703e900f25366196b81df2d2fe718";
   };
 
