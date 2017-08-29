From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] massif-visualizer: 0.3.90 unstable -> 0.4.0 stable
Date: Tue, 29 Aug 2017 15:04:51 +0000
Message-ID: <28689.patch.821f342df130@nixpkgs.nixlore.dev>
In-Reply-To: <28689@nixpkgs.nixlore.dev>
References: <28689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28689/commits/821f342df1307065913fc41ba16bac223e40d314
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/massif-visualizer/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/massif-visualizer/default.nix b/pkgs/development/tools/analysis/massif-visualizer/default.nix
index 79c826c08fef..f3195a23f883 100644
--- a/pkgs/development/tools/analysis/massif-visualizer/default.nix
+++ b/pkgs/development/tools/analysis/massif-visualizer/default.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   name = "massif-visualizer-${version}";
-  version = "0.3.90";
+  version = "0.4.0";
 
   src = fetchurl {
-    url = "mirror://kde/unstable/massif-visualizer/${version}/src/${name}.tar.xz";
-    sha256 = "9940fa90137ca5eef08b9ec220825fadbf03db423a670a2c7fe3edab271d9922";
+    url = "mirror://kde/stable/massif-visualizer/${version}/src/${name}.tar.xz";
+    sha256 = "0yawzp5lw7ryjcpqkhz70q4hc5hwq5imq5lgqnwgss057zcln7z8";
   };
 
   nativeBuildInputs = [ automoc4 cmake gettext perl pkgconfig ];
