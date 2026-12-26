From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.tuxedo-drivers: 4.25.0 -> 4.26.1_rc
Date: Sat, 26 Dec 2026 23:57:59 +0000
Message-ID: <607818.patch.087c06efaf78@nixpkgs.nixlore.dev>
In-Reply-To: <607818@nixpkgs.nixlore.dev>
References: <607818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607818/commits/087c06efaf78b5bfbfa596a37b86b375354df966
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226235759.A4VKvYj6d1qcwP2Ka8GavryKVUt4Y0p26wyi42TmcdI@z>

---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index e9d73e6a8338..35b8f4d21bb0 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tuxedo-drivers-${kernel.version}";
-  version = "4.25.0";
+  version = "4.26.1_rc";
 
   src = fetchFromGitLab {
     group = "tuxedocomputers";
     owner = "development/packages";
     repo = "tuxedo-drivers";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AER+JPl3lem1OFV51VdOZAnr3Uy1BFSpEJNrE+shYis=";
+    hash = "sha256-fxJEYDkN6ASyio0RJLC4kOVUeAKIPralYQsfLhZ8sCI=";
   };
 
   patches = [ ./no-cp-usr.patch ];
