From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] fdm: 1.7 -> 1.8
Date: Mon, 29 Dec 2014 00:26:35 +0000
Message-ID: <5496.patch.23e432ea1ec4@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/23e432ea1ec44ed859a932cbd60c2ad52a44badc
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/fdm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/fdm/default.nix b/pkgs/tools/networking/fdm/default.nix
index 7a9e3fc0d1d9..4384405dddc8 100644
--- a/pkgs/tools/networking/fdm/default.nix
+++ b/pkgs/tools/networking/fdm/default.nix
@@ -5,10 +5,10 @@ let
   buildInputs = [ openssl tdb zlib flex bison ];
   sourceInfo = rec {
     baseName="fdm";
-    version = "1.7";
+    version = "1.8";
     name="${baseName}-${version}";
     url="mirror://sourceforge/${baseName}/${baseName}/${name}.tar.gz";
-    sha256 = "0apg1jasn4m5j3vh0v9lr2l3lyzy35av1ylxr0wf8k0j9w4p8i28";
+    sha256 = "0hi39f31ipv8f9wxb41pajvl61w6vaapl39wq8v1kl9c7q6h0k2g";
   };
 in
 stdenv.mkDerivation {
