From: "Kirill Boltaev" <aske@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vbam: 2.1.4 -> 2019-12-26
Date: Sat, 28 Dec 2019 17:06:53 +0000
Message-ID: <76617.patch.5c652400421e@nixpkgs.nixlore.dev>
In-Reply-To: <76617@nixpkgs.nixlore.dev>
References: <76617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76617/commits/5c652400421e9252dde452af08486a130d10998c
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/vbam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/vbam/default.nix b/pkgs/misc/emulators/vbam/default.nix
index e44b45dbb4bc..955fed0c8599 100644
--- a/pkgs/misc/emulators/vbam/default.nix
+++ b/pkgs/misc/emulators/vbam/default.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation rec {
   pname = "visualboyadvance-m";
-  version = "2.1.4";
+  version = "2019-12-26";
   src = fetchFromGitHub {
     owner = "visualboyadvance-m";
     repo = "visualboyadvance-m";
-    rev = "v${version}";
-    sha256 = "1kgpbvng3c12ws0dy92zc0azd94h0i3j4vm7b67zc8mi3pqsppdg";
+    rev = "d3397e6a1a777ca037c014510689b75da9e197db";
+    sha256 = "079cn76sif5jzdl5xpa4rv6iyx4z3xp9fv2nzdbxqgdwi8dh0dr8";
   };
 
   nativeBuildInputs = [ cmake pkgconfig ];
