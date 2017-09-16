From: "Georges Dubus" <georges.dubus@soundcloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nox: 0.0.5 -> 0.0.6
Date: Sat, 16 Sep 2017 18:33:58 +0000
Message-ID: <29477.patch.ccb3cd9ee545@nixpkgs.nixlore.dev>
In-Reply-To: <29477@nixpkgs.nixlore.dev>
References: <29477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29477/commits/ccb3cd9ee5456aedf2f46db7433e21a0fc920e62
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nox/default.nix b/pkgs/tools/package-management/nox/default.nix
index bba7c3d7fa69..f12af074d412 100644
--- a/pkgs/tools/package-management/nox/default.nix
+++ b/pkgs/tools/package-management/nox/default.nix
@@ -2,12 +2,12 @@
 
 pythonPackages.buildPythonApplication rec {
   name = "nox-${version}";
-  version = "0.0.5";
+  version = "0.0.6";
   namePrefix = "";
 
   src = fetchurl {
     url = "mirror://pypi/n/nix-nox/nix-nox-${version}.tar.gz";
-    sha256 = "1kwrkp7njxn2sqmmzy5d33d07gawbw2ab2bmfjz0y1r23z9iadf2";
+    sha256 = "1qcbhdnhdhhv7q6cqdgv0q55ic8fk18526zn2yb12x9r1s0lfp9z";
   };
 
   buildInputs = [ pythonPackages.pbr git ];
