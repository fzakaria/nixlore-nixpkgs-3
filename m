From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Remove alignment whitespace
Date: Fri, 12 Oct 2018 18:01:44 +0000
Message-ID: <48278.patch.14b10e958255@nixpkgs.nixlore.dev>
In-Reply-To: <48278@nixpkgs.nixlore.dev>
References: <48278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48278/commits/14b10e95825586a4a12e849356b4f328972e9e50
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af883f5c66da..1474f7df55eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7872,13 +7872,13 @@ with pkgs;
 
   avrgcclibc = throw "avrgcclibs are now separate packages, install avrbinutils, avrgcc and avrlibc";
 
-  avrbinutils      = callPackage ../development/misc/avr/binutils {};
+  avrbinutils = callPackage ../development/misc/avr/binutils {};
 
   avrgcc-unwrapped = callPackage ../development/misc/avr/gcc {};
 
-  avrgcc           = callPackage ../development/misc/avr/gcc/wrapper.nix {};
+  avrgcc = callPackage ../development/misc/avr/gcc/wrapper.nix {};
 
-  avrlibc          = callPackage ../development/misc/avr/libc {};
+  avrlibc = callPackage ../development/misc/avr/libc {};
 
   avr8burnomat = callPackage ../development/misc/avr8-burn-omat { };
 
