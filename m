From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] horst: 2015-07-22 -> 2016-03-15
Date: Tue, 29 Mar 2016 03:12:29 +0000
Message-ID: <14282.patch.fbdcbaf25c19@nixpkgs.nixlore.dev>
In-Reply-To: <14282@nixpkgs.nixlore.dev>
References: <14282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14282/commits/fbdcbaf25c197cc71e1e2276306f50d4e8b966c4
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/horst/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/horst/default.nix b/pkgs/tools/networking/horst/default.nix
index 0f18534d2004..4a756711e8ee 100644
--- a/pkgs/tools/networking/horst/default.nix
+++ b/pkgs/tools/networking/horst/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "horst-${version}";
-  version = "git-2015-07-22";
+  version = "git-2016-03-15";
 
   src = fetchFromGitHub {
     owner = "br101";
     repo = "horst";
-    rev = "b62fc20b98690061522a431cb278d989e21141d8";
-    sha256 = "176yma8v2bsab2ypgmgzvjg0bsbnk9sga3xpwkx33mwm6q79kd6g";
+    rev = "9d5c2f387607ac1c174b59497557b8985cdb788b";
+    sha256 = "0a4ixc9xbc818hw7rai24i1y8nqq2aqxqd938ax89ik4pfd2w3l0";
   };
 
   nativeBuildInputs = [ pkgconfig ];
