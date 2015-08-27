From: "Andrew Kelley" <superjoe30@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack2: update from b5bceb to 460063
Date: Thu, 27 Aug 2015 02:02:27 +0000
Message-ID: <9467.patch.b510015e9bca@nixpkgs.nixlore.dev>
In-Reply-To: <9467@nixpkgs.nixlore.dev>
References: <9467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9467/commits/b510015e9bca672ff4db7d731459e5e2621ea3ba
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index eb80937b6a35..4099c5be1a9c 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation rec {
   name = "${prefix}jack2-${version}";
-  version = "2015-06-02";
+  version = "2015-08-25";
 
   src = fetchFromGitHub {
     owner = "jackaudio";
     repo = "jack2";
-    rev = "b5bceb50c708f55cc569c3e1f0f1876a49fbdade";
-    sha256 = "0dc00729wkbxnbhnmyfam1wdwd5m8jvrjccypb32bj072jqaqaw7";
+    rev = "460063d8dc2cb465e22fd538239817a0cb0baec6";
+    sha256 = "059vvz92ca47wgbgm2025a20rcmkqwnzhnnq0lcbqkg3zzax2lrs";
   };
 
   nativeBuildInputs = [ pkgconfig python makeWrapper ];
