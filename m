From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zopfli: removed roconnor as a maintainer
Date: Mon, 08 Jun 2015 20:23:17 +0000
Message-ID: <8237.patch.e593a8d3bf8c@nixpkgs.nixlore.dev>
In-Reply-To: <8237@nixpkgs.nixlore.dev>
References: <8237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8237/commits/e593a8d3bf8cbc3b3f97b148a2902e970658b3e3
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

roconnor was added as a maintainer by accident
---
 pkgs/tools/compression/zopfli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/zopfli/default.nix b/pkgs/tools/compression/zopfli/default.nix
index 93da9b15a9e5..354afb8d1787 100644
--- a/pkgs/tools/compression/zopfli/default.nix
+++ b/pkgs/tools/compression/zopfli/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation rec {
       '';
     platforms = stdenv.lib.platforms.linux;
     license = stdenv.lib.licenses.asl20;
-    maintainers = with maintainers; [ roconnor bobvanderlinden ];
+    maintainers = with maintainers; [ bobvanderlinden ];
   };
 }
