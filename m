From: "Thiago Areias" <thiago.areias@booking.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updates pmdk from 1.6.1 to 1.7
Date: Sat, 05 Oct 2019 00:17:01 +0000
Message-ID: <70427.patch.f681016b03df@nixpkgs.nixlore.dev>
In-Reply-To: <70427@nixpkgs.nixlore.dev>
References: <70427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70427/commits/f681016b03dfb701c3d8e66dd906d97a75323125
X-GitHub-Login: santiagoalvarez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pmdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pmdk/default.nix b/pkgs/development/libraries/pmdk/default.nix
index eae21639110a..27351522789c 100644
--- a/pkgs/development/libraries/pmdk/default.nix
+++ b/pkgs/development/libraries/pmdk/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pmdk";
-  version = "1.6.1";
+  version = "1.7";
 
   src = fetchFromGitHub {
     owner  = "pmem";
     repo   = "pmdk";
     rev    = "refs/tags/${version}";
-    sha256 = "0iphvm9x8ly8srn3rn50qjp7339x5gpixn77n022xxr79g8jbxy6";
+    sha256 = "1833sq0f1msaqwn31dn1fp37a6d5zp995i9gkazanydmppi2qy0i";
   };
 
   nativeBuildInputs = [ autoconf pkgconfig ];
