From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/29] gsoap: 2.8.16 -> 2.8.37
Date: Fri, 04 Nov 2016 02:11:56 +0000
Message-ID: <20142.patch.fd60b6392852@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/fd60b6392852181ec4a9c94b3e874d47fc638b29
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gsoap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gsoap/default.nix b/pkgs/development/libraries/gsoap/default.nix
index d1140319611d..bf1d29dae0e8 100644
--- a/pkgs/development/libraries/gsoap/default.nix
+++ b/pkgs/development/libraries/gsoap/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "gsoap-${version}";
-  version = "2.8.16";
+  version = "2.8.37";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/gsoap2/gSOAP/gsoap_${version}.zip";
-    sha256 = "00lhhysa9f9ychkvn1ij0ngr54l1dl9ww801yrliwq5c05gql7a6";
+    url = "mirror://sourceforge/project/gsoap2/gsoap-2.8/gsoap_${version}.zip";
+    sha256 = "1nvf5hgwff1agqdzbn3qc5569jzm14qkwqws0673z6hv2l3lijx3";
   };
 
   buildInputs = [ unzip m4 bison flex openssl zlib ];
