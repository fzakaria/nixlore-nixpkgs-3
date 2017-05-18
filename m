From: =?utf-8?q?Val=C3=A9rian_Galliat?= <val@codejam.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add myself as a maintainer
Date: Thu, 18 May 2017 23:05:36 +0000
Message-ID: <25904.patch.8d2dc4c4f3d2@nixpkgs.nixlore.dev>
In-Reply-To: <25904@nixpkgs.nixlore.dev>
References: <25904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25904/commits/8d2dc4c4f3d2b6a56bb2285ec5503f4dab3db84b
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                        | 1 +
 pkgs/applications/graphics/timelapse-deflicker/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index af91ea5be243..0acb8473689a 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -561,6 +561,7 @@
   vlstill = "Vladimír Štill <xstill@fi.muni.cz>";
   vmandela = "Venkateswara Rao Mandela <venkat.mandela@gmail.com>";
   vmchale = "Vanessa McHale <tmchale@wisc.edu>";
+  valeriangalliat = "Valérian Galliat <val@codejam.info>";
   volhovm = "Mikhail Volkhov <volhovm.cs@gmail.com>";
   volth = "Jaroslavas Pocepko <jaroslavas@volth.com>";
   vozz = "Oliver Hunt <oliver.huntuk@gmail.com>";
diff --git a/pkgs/applications/graphics/timelapse-deflicker/default.nix b/pkgs/applications/graphics/timelapse-deflicker/default.nix
index 07c8a039db23..b4ddb1436856 100644
--- a/pkgs/applications/graphics/timelapse-deflicker/default.nix
+++ b/pkgs/applications/graphics/timelapse-deflicker/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
     description = "Simple script to deflicker images taken for timelapses";
     homepage = https://github.com/cyberang3l/timelapse-deflicker;
     license = licenses.gpl3;
+    maintainers = with maintainers; [ valeriangalliat ];
     platforms = platforms.unix;
   };
 }
