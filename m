From: "Markus Schmidl" <markus.schmidl@ymail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry: update patch url
Date: Thu, 02 May 2019 01:27:04 +0000
Message-ID: <60699.patch.41e7d6da8e8b@nixpkgs.nixlore.dev>
In-Reply-To: <60699@nixpkgs.nixlore.dev>
References: <60699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60699/commits/41e7d6da8e8bf0ae588071feb4ec3abf9448edc0
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
index 87df0ffd834d..9ee96568b0d9 100644
--- a/pkgs/tools/security/pinentry/default.nix
+++ b/pkgs/tools/security/pinentry/default.nix
@@ -20,8 +20,8 @@ stdenv.mkDerivation rec {
 
   patches = lib.optionals (gtk2 != null) [
     (fetchpatch {
-      url = https://sources.debian.org/data/main/p/pinentry/1.1.0-1/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch;
-      sha256 = "15r1axby3fdlzz9wg5zx7miv7gqx2jy4immaw4xmmw5skiifnhfd";
+      url = https://salsa.debian.org/debian/pinentry/raw/debian/1.1.0-1/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch;
+      sha256 = "0zv8pfvadqy26cc3cxlyva3zrk5ai4mdzmv3m9kiqxmbmn8v04fi";
     })
   ];
 
