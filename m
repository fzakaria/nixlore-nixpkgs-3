From: "Averell Dalton" <averell+nixpkgs@rxd4.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anki: 2.1.14 -> 2.1.15
Date: Fri, 30 Aug 2019 00:24:28 +0000
Message-ID: <67738.patch.a3598952c6f0@nixpkgs.nixlore.dev>
In-Reply-To: <67738@nixpkgs.nixlore.dev>
References: <67738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67738/commits/a3598952c6f072d2b910c30f28f2e2efd669a0a7
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 52ecaaefd828..cd7f941ccd18 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -32,10 +32,10 @@ let
     # when updating, also update rev-manual to a recent version of
     # https://github.com/dae/ankidocs
     # The manual is distributed independently of the software.
-    version = "2.1.14";
-    sha256-pkg = "0yw2lij8h6cbvyybsyypzw1l0r1si1gh82fzsyyzcyxd4h4m3f4l";
-    rev-manual = "04210375b949a6555095962bba547ae27b39fe77";
-    sha256-manual = "03kyjsz30ri0l6zq7x13xnq7naapm8vh9yybsm6f67hvd1k1ycrd";
+    version = "2.1.15";
+    sha256-pkg = "12dvyf3j9df4nrhhnqbzd9b21rpzkh4i6yhhangn2zf7ch0pclss";
+    rev-manual = "8f6387867ac37ef3fe9d0b986e70f898d1a49139";
+    sha256-manual = "0pm5slxn78r44ggvbksz7rv9hmlnsvn9z811r6f63dsc8vm6mfml";
 
     manual = stdenv.mkDerivation {
       name = "anki-manual-${version}";
