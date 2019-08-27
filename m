From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cbmem: 4.9 -> 4.10
Date: Tue, 27 Aug 2019 06:52:21 +0000
Message-ID: <67547.patch.05aeb59d3e31@nixpkgs.nixlore.dev>
In-Reply-To: <67547@nixpkgs.nixlore.dev>
References: <67547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67547/commits/05aeb59d3e312071b252a96f666f110bb37730e0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cbmem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/cbmem/default.nix b/pkgs/tools/misc/cbmem/default.nix
index d2efea1c03a6..a9d32b14ed8e 100644
--- a/pkgs/tools/misc/cbmem/default.nix
+++ b/pkgs/tools/misc/cbmem/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "cbmem";
-  version = "4.9";
+  version = "4.10";
 
   src = fetchurl {
     url = "https://coreboot.org/releases/coreboot-${version}.tar.xz";
-    sha256 = "0xkai65d3z9fivwscbkm7ndcw2p9g794xz8fwdv979w77n5qsdij";
+    sha256 = "1jsiz17afi2lqg1jv6lsl8s05w7vr7iwgg86y2qp369hcz6kcwfa";
   };
 
   buildPhase = ''
