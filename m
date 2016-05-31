From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] calcurse: 4.0.0 -> 4.1.0
Date: Tue, 31 May 2016 10:53:00 +0000
Message-ID: <15856.patch.66ae1579c905@nixpkgs.nixlore.dev>
In-Reply-To: <15856@nixpkgs.nixlore.dev>
References: <15856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15856/commits/66ae1579c905a0df46bb535144ac8f5e600bbf81
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calcurse/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/calcurse/default.nix b/pkgs/applications/misc/calcurse/default.nix
index 9211ef0ab83e..cebb7c8117f1 100644
--- a/pkgs/applications/misc/calcurse/default.nix
+++ b/pkgs/applications/misc/calcurse/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, ncurses, gettext}:
 
 stdenv.mkDerivation {
-  name = "calcurse-4.0.0";
+  name = "calcurse-4.1.0";
 
   src = fetchurl {
-    url = http://calcurse.org/files/calcurse-4.0.0.tar.gz;
-    sha256 = "0d33cpkbhyidvm3xx6iw9ljqdvl6477c2kcwix3bs63nj0ch06v2";
+    url = http://calcurse.org/files/calcurse-4.1.0.tar.gz;
+    sha256 = "1i22kdhzgzw4flqqd7pfzjpac2997ji5yc416bb2rfgvin63yhna";
   };
 
   buildInputs = [ncurses gettext];
