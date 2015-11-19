From: "Marcus Crestani" <marcus@crestani.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] html2text: Enable on OS X.
Date: Thu, 19 Nov 2015 07:49:09 +0000
Message-ID: <11143.patch.64ef239c0244@nixpkgs.nixlore.dev>
In-Reply-To: <11143@nixpkgs.nixlore.dev>
References: <11143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11143/commits/64ef239c0244a72b216f0f2f31d8c36489bd7b61
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/html2text/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/html2text/default.nix b/pkgs/tools/text/html2text/default.nix
index 4f2eeb4be205..586b34621a92 100644
--- a/pkgs/tools/text/html2text/default.nix
+++ b/pkgs/tools/text/html2text/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     description = "Convert HTML to plain text";
     homepage = http://www.mbayer.de/html2text/;
     license = stdenv.lib.licenses.gpl2Plus;
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
     maintainers = [ stdenv.lib.maintainers.eikek ];
   };
 }
