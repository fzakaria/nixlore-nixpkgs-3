From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] 0.2.1
Date: Thu, 17 Mar 2016 10:35:26 +0000
Message-ID: <13988.patch.92ae10fc2f19@nixpkgs.nixlore.dev>
In-Reply-To: <13988@nixpkgs.nixlore.dev>
References: <13988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13988/commits/92ae10fc2f19c3cdbf1780662d90a2ad00d778d5
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/dynamic-colors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/dynamic-colors/default.nix b/pkgs/tools/misc/dynamic-colors/default.nix
index 4fe6e14daf19..b32f8f43146f 100644
--- a/pkgs/tools/misc/dynamic-colors/default.nix
+++ b/pkgs/tools/misc/dynamic-colors/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "dynamic-colors-${version}";
-  version = "0.2.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "peterhoeg";
     repo = "dynamic-colors";
     rev = "v${version}";
-    sha256 = "0nm0jv77hvdhdsbrh7j4ky7gx6qxcvl7k145mm9kf5ww0b40f6hv";
+    sha256 = "061lh4qjk4671hwzmj55n3gy5hsi4p3hb30hj5bg3s6glcsbjpr5";
   };
 
   dontBuild = true;
