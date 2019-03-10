From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proot: 5.1.0.20181214 -> 5.1.0.20190305
Date: Sun, 10 Mar 2019 00:44:30 +0000
Message-ID: <57195.patch.cd1471779ca0@nixpkgs.nixlore.dev>
In-Reply-To: <57195@nixpkgs.nixlore.dev>
References: <57195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57195/commits/cd1471779ca04abc7b43a689d14918529f652285
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/proot-me/PRoot/compare/11972c0dab34e088c55c16a94d26c399ca7a26d8...ff61c86cb26f71c06af22574d9d4cc3a77292781
---
 pkgs/tools/system/proot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/proot/default.nix b/pkgs/tools/system/proot/default.nix
index 1d72429323d8..4e4bf1785f18 100644
--- a/pkgs/tools/system/proot/default.nix
+++ b/pkgs/tools/system/proot/default.nix
@@ -49,8 +49,8 @@
     })
   ];
 } else {
-  version = "5.1.0.20181214";
-  sha256 = "07g1gfyjq7rypjdwxw495sk8k1y2i3y3nsm1rh9kgx3z47z28aah";
-  rev = "11972c0dab34e088c55c16a94d26c399ca7a26d8";
+  version = "5.1.0.20190305";
+  sha256 = "0qink34bjv0lshf3c8997w39r8yxgbhxpjbxw47l5xkvimlpc0dl";
+  rev = "ff61c86cb26f71c06af22574d9d4cc3a77292781";
   patches = [];
 })
