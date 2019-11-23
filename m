From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iperf3: correct license to bsd3
Date: Sat, 23 Nov 2019 02:45:11 +0000
Message-ID: <73949.patch.9f5c74ea7ba5@nixpkgs.nixlore.dev>
In-Reply-To: <73949@nixpkgs.nixlore.dev>
References: <73949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73949/commits/9f5c74ea7ba50a28ecf219c5bee631c04fb62002
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoth http://software.es.net/iperf:
> [iperf3] is released under a three-clause BSD license.
---
 pkgs/tools/networking/iperf/3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/iperf/3.nix b/pkgs/tools/networking/iperf/3.nix
index 4e2c27e2d409..c59eb09f4c5c 100644
--- a/pkgs/tools/networking/iperf/3.nix
+++ b/pkgs/tools/networking/iperf/3.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     homepage = http://software.es.net/iperf/;
     description = "Tool to measure IP bandwidth using UDP or TCP";
     platforms = platforms.unix;
-    license = "as-is";
+    license = licenses.bsd3;
     maintainers = with maintainers; [ fpletz ];
   };
 }
