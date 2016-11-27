From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pamix: 1.4.1 -> 1.5
Date: Sun, 27 Nov 2016 02:30:14 +0000
Message-ID: <20746.patch.a9aa372186fd@nixpkgs.nixlore.dev>
In-Reply-To: <20746@nixpkgs.nixlore.dev>
References: <20746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20746/commits/a9aa372186fd05bc96fcda938d5621bed15167d2
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pamix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/pamix/default.nix b/pkgs/applications/audio/pamix/default.nix
index 8f71c848f184..dbf3cd92b5d0 100644
--- a/pkgs/applications/audio/pamix/default.nix
+++ b/pkgs/applications/audio/pamix/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   name = "pamix-${version}";
-  version = "1.4.1";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner  = "patroclos";
     repo   = "pamix";
-    rev    = "v${version}";
-    sha256 = "06pxpalzynb8z7qwhkfs7sj823k9chdmpyj40rp27f2znf2qga19";
+    rev    = version;
+    sha256 = "1d6b0iv8p73bwq88kdaanm4igvmp9rkq082vyaxpc67mz398yjbp";
   };
 
   nativeBuildInputs = [ autoreconfHook autoconf-archive pkgconfig ];
