From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic: fix sha256
Date: Mon, 22 Dec 2014 04:18:03 +0000
Message-ID: <5429.patch.bee4a4e5dc47@nixpkgs.nixlore.dev>
In-Reply-To: <5429@nixpkgs.nixlore.dev>
References: <5429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5429/commits/bee4a4e5dc47bc7df6b67f1259c585088e566a55
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/attic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/attic/default.nix b/pkgs/tools/backup/attic/default.nix
index f63c609c26d0..e9a8ca466129 100644
--- a/pkgs/tools/backup/attic/default.nix
+++ b/pkgs/tools/backup/attic/default.nix
@@ -6,7 +6,7 @@ python3Packages.buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://github.com/jborg/attic/archive/0.14.tar.gz";
-    sha256 = "929da4b2e900770cd31558e87074ade347b44937c944218549259ea64646f203";
+    sha256 = "0zabh6cq7v1aml83y2r475vvy3mmmjbvkijk0bnyfx73z8hmsa3z";
   };
 
   propagatedBuildInputs = with python3Packages;
