From: "Wayne Scott" <wsc9tt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] attic: upgrade to 0.14
Date: Wed, 17 Dec 2014 21:57:22 +0000
Message-ID: <5374.patch.6be123091b6e@nixpkgs.nixlore.dev>
In-Reply-To: <5374@nixpkgs.nixlore.dev>
References: <5374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5374/commits/6be123091b6ed4b568397f1fc5f4f7c9850448fc
X-GitHub-Login: wscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/attic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/attic/default.nix b/pkgs/tools/backup/attic/default.nix
index 76d2e4653f73..10927a507103 100644
--- a/pkgs/tools/backup/attic/default.nix
+++ b/pkgs/tools/backup/attic/default.nix
@@ -4,8 +4,8 @@ python3Packages.buildPythonPackage rec {
   name = "attic-0.13";
 
   src = fetchurl {
-      url = "https://github.com/jborg/attic/archive/0.13.tar.gz";
-      sha256 = "da1c4c0759b541e72f6928341c863b406448351769113165d86d8393a5db98a3";
+      url = "https://github.com/jborg/attic/archive/0.14.tar.gz";
+      sha256 = "929da4b2e900770cd31558e87074ade347b44937c944218549259ea64646f203";
       };
 
   buildInputs = with python3Packages;
