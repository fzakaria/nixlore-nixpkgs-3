From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] nixUnstable: Update to 1.11pre4244_133a421
Date: Fri, 18 Dec 2015 08:21:21 +0000
Message-ID: <11804.patch.dbf282718431@nixpkgs.nixlore.dev>
In-Reply-To: <11804@nixpkgs.nixlore.dev>
References: <11804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11804/commits/dbf2827184313e06401bb8bb6345152a23a9f11a
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1286435499c997c03afe885d71f0564df7714b91)
---
 pkgs/tools/package-management/nix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index bf8db8d090b4..bb0154a4b2c0 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -94,10 +94,10 @@ in rec {
    };
 
    nixUnstable = lib.lowPrio (common rec {
-     name = "nix-1.11pre4243_2075ec8";
+     name = "nix-1.11pre4244_133a421";
      src = fetchurl {
-       url = "http://hydra.nixos.org/build/26679786/download/4/${name}.tar.xz";
-       sha256 = "19202fd309a4d78a16e920c13d1144b47bffc594c9147eb5ebbf02141e5c1cd3";
+       url = "http://hydra.nixos.org/build/26680779/download/4/${name}.tar.xz";
+       sha256 = "cb98e3e0791c3f5a508990e8ddba02ce7fe9282a9fe151c743206c1410cdfd93";
      };
    });
 
