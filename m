From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nextnpr: 2018.12.29 -> 2019.01.08
Date: Tue, 08 Jan 2019 21:20:38 +0000
Message-ID: <53671.patch.0e6ccc44ffb0@nixpkgs.nixlore.dev>
In-Reply-To: <53671@nixpkgs.nixlore.dev>
References: <53671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53671/commits/0e6ccc44ffb0135b2fdd742930bd4725828f79bb
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/compilers/nextpnr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
index 042cd783360f..c9e97e402303 100644
--- a/pkgs/development/compilers/nextpnr/default.nix
+++ b/pkgs/development/compilers/nextpnr/default.nix
@@ -7,13 +7,13 @@ let
 in
 stdenv.mkDerivation rec {
   name = "nextpnr-${version}";
-  version = "2018.12.29";
+  version = "2019.01.08";
 
   src = fetchFromGitHub {
     owner  = "yosyshq";
     repo   = "nextpnr";
-    rev    = "eb456ef476e8342b4709d71cbff6ef22a714d6ec";
-    sha256 = "1gw9r8c6wyfhbzhm3hz1xpbq8ax27qnjwlrimzcykrr9r1cykiik";
+    rev    = "c1d15c749c2aa105ee7b38ebe1b60a27e3743e8c";
+    sha256 = "082ac03s6164s7dwz1l9phshl8m1lizn45jykabrhks5jcccchbh";
   };
 
   nativeBuildInputs = [ cmake ];
