From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sch_cake: 2017-01-28 -> 2017-07-16
Date: Mon, 28 Aug 2017 20:55:46 +0000
Message-ID: <28652.patch.86c55fbb996f@nixpkgs.nixlore.dev>
In-Reply-To: <28652@nixpkgs.nixlore.dev>
References: <28652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28652/commits/86c55fbb996f00a20788e643ea8afb1e0b64ab55
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sch_cake/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/sch_cake/default.nix b/pkgs/os-specific/linux/sch_cake/default.nix
index 72dfea082ef6..1522f277fed7 100644
--- a/pkgs/os-specific/linux/sch_cake/default.nix
+++ b/pkgs/os-specific/linux/sch_cake/default.nix
@@ -3,13 +3,13 @@
 assert stdenv.lib.versionAtLeast kernel.version "4.4";
 
 stdenv.mkDerivation {
-  name = "sch_cake-2017-01-28";
+  name = "sch_cake-2017-07-16";
 
   src = fetchFromGitHub {
     owner = "dtaht";
     repo = "sch_cake";
-    rev = "9789742cfc596d48583ba4cdbc8f38d026121fa6";
-    sha256 = "03xgkqrv8d9q8rr21awbld0kvwglyinpm71nk16gvm4rd37c5h76";
+    rev = "e641a56f27b6848736028f87eda65ac3df9f99f7";
+    sha256 = "08582jy01j32b3mj8hf6m8687qrcz64zv2m236j24inlkmd94q21";
   };
 
   hardeningDisable = [ "pic" ];
