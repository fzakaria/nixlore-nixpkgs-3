From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-theme: 2016-10-13 -> 2016-11-25
Date: Wed, 07 Dec 2016 18:54:02 +0000
Message-ID: <20980.patch.1039d9d7ebaf@nixpkgs.nixlore.dev>
In-Reply-To: <20980@nixpkgs.nixlore.dev>
References: <20980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20980/commits/1039d9d7ebafa38aabe7f96e69dbedac8beb39c5
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/arc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/themes/arc/default.nix b/pkgs/misc/themes/arc/default.nix
index 09599604a472..523ac16bf6a2 100644
--- a/pkgs/misc/themes/arc/default.nix
+++ b/pkgs/misc/themes/arc/default.nix
@@ -3,13 +3,13 @@
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
   pname = "arc-theme";
-  version = "2016-10-13";
+  version = "2016-11-25";
 
   src = fetchFromGitHub {
     owner = "horst3180";
     repo = pname;
-    rev = "a9ce9d56ae61f23592fa4a8c200085dde7b43e07";
-    sha256 = "02w8nckd4q548shdgml9ndnbnq1g7nq6v8df89mx4l3lc9r6354y";
+    rev = "d641d3de1641a9aa0a0f6ac1bacec91d9fdd3326";
+    sha256 = "06ysd19bpqsng2bp2gqzn0wpjhldxgwvlzngrs6mkm9hr7ky5z00";
   };
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
