From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] icestorm: 2018.09.04 -> 2018.12.31
Date: Tue, 08 Jan 2019 21:20:37 +0000
Message-ID: <53671.patch.e1828ec0da85@nixpkgs.nixlore.dev>
In-Reply-To: <53671@nixpkgs.nixlore.dev>
References: <53671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53671/commits/e1828ec0da85cd5933770139ae1b1949e4203903
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/tools/icestorm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/icestorm/default.nix b/pkgs/development/tools/icestorm/default.nix
index 345a25082164..68e217f9aabb 100644
--- a/pkgs/development/tools/icestorm/default.nix
+++ b/pkgs/development/tools/icestorm/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "icestorm-${version}";
-  version = "2018.09.04";
+  version = "2018.12.31";
 
   src = fetchFromGitHub {
     owner  = "cliffordwolf";
     repo   = "icestorm";
-    rev    = "8f61acd0556c8afee83ec2e77dedb03e700333d9";
-    sha256 = "1dwix8bb87xqf27dixdnfp47pll8739h9m9aw8wvvwz4s4989q6v";
+    rev    = "c0cbae88ab47a3879aacf80d53b6a85710682a6b";
+    sha256 = "0bqm0rpywm64yvbq75klpyzb1g9sdsp1kvdlyqg4hvm8jw9w8lya";
   };
 
   nativeBuildInputs = [ pkgconfig ];
