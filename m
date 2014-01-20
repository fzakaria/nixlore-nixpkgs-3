From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux: Update from 3.10.25 -> 3.10.27
Date: Mon, 20 Jan 2014 01:25:43 +0000
Message-ID: <1553.patch.25dee548d726@nixpkgs.nixlore.dev>
In-Reply-To: <1553@nixpkgs.nixlore.dev>
References: <1553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1553/commits/25dee548d72656a0b86d633184559ba2132cd65c
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-3.10.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-3.10.nix b/pkgs/os-specific/linux/kernel/linux-3.10.nix
index 4cb600b5238e..7ff2ed0aad0a 100644
--- a/pkgs/os-specific/linux/kernel/linux-3.10.nix
+++ b/pkgs/os-specific/linux/kernel/linux-3.10.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, ... } @ args:
 
 import ./generic.nix (args // rec {
-  version = "3.10.25";
+  version = "3.10.27";
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v3.x/linux-${version}.tar.xz";
-    sha256 = "1kf75br35i35p231i3z3blf90zv1xns26bcd0gwhlkxgvs46vi56";
+    sha256 = "0zjmfskb7m5wg2w9w1kks3jn7xc6b7ijw5ccdsw98l8zsdaknyvz";
   };
 
   features.iwlwifi = true;
