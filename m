From: "Sander Hollaar" <git@humilis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 18.03-pinentry-debian-patch - anonscm.debian.org has migrated to salsa.debian.org
Date: Fri, 08 Jun 2018 15:29:05 +0000
Message-ID: <41708.patch.57d5883ae3c3@nixpkgs.nixlore.dev>
In-Reply-To: <41708@nixpkgs.nixlore.dev>
References: <41708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41708/commits/57d5883ae3c31d09bdb4a85e74739d610771e996
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index ac00c1fd5443..636f515a133f 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation rec {
 
   patches = lib.optionals (gtk2 != null) [
     (fetchpatch {
-      url = https://anonscm.debian.org/cgit/pkg-gnupg/pinentry.git/plain/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch;
-      sha256 = "15r1axby3fdlzz9wg5zx7miv7gqx2jy4immaw4xmmw5skiifnhfd";
+      url = https://sources.debian.org/data/main/p/pinentry/1.1.0-1/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch;
+      sha256 = "0zv8pfvadqy26cc3cxlyva3zrk5ai4mdzmv3m9kiqxmbmn8v04fi";
     })
   ];
 
