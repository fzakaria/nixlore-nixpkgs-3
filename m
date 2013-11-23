From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Minor changes to Bochs expression.
Date: Sat, 23 Nov 2013 04:46:39 +0000
Message-ID: <1266.patch.81d7906e1908@nixpkgs.nixlore.dev>
In-Reply-To: <1266@nixpkgs.nixlore.dev>
References: <1266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1266/commits/81d7906e1908c2cc6302432cb1d591a0877430cc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/bochs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/bochs/default.nix b/pkgs/applications/virtualization/bochs/default.nix
index 440ac66b6c5f..6b8cf5dc0356 100644
--- a/pkgs/applications/virtualization/bochs/default.nix
+++ b/pkgs/applications/virtualization/bochs/default.nix
@@ -57,5 +57,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://bochs.sourceforge.net/;
     license = "LGPL";
+    platforms = stdenv.lib.platforms.linux;
   };
-}
\ No newline at end of file
+}
