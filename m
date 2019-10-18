From: "Thorsten Weber" <cpt.chaos83@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gwenhywfar: 4.20.0 -> 5.2.0
Date: Fri, 18 Oct 2019 00:21:30 +0000
Message-ID: <71304.patch.b90f385aae2a@nixpkgs.nixlore.dev>
In-Reply-To: <71304@nixpkgs.nixlore.dev>
References: <71304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71304/commits/b90f385aae2a28e3ef51f64b0992ca10f7a2ccf8
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aqbanking/gwenhywfar.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/aqbanking/gwenhywfar.nix b/pkgs/development/libraries/aqbanking/gwenhywfar.nix
index c6c5d7edce2e..f06c223813d2 100644
--- a/pkgs/development/libraries/aqbanking/gwenhywfar.nix
+++ b/pkgs/development/libraries/aqbanking/gwenhywfar.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gwenhywfar";
-  version = "4.20.0";
+  version = "5.2.0";
 
   src = fetchurl {
-    url = https://www.aquamaniac.de/rdm/attachments/download/10/gwenhywfar-4.20.0.tar.gz;
-    sha256 = "1c0g3f8jk6j693774ifslx2ds4ksabgbbalhhm9gk20kpamxm22s";
+    url = https://www.aquamaniac.de/rdm/attachments/download/256/gwenhywfar-5.2.0.tar.gz;
+    sha256 = "0ri79mfy9qr7phqbshdwanz345mk1lwl17fbrj3w7j1jma0iz3pd";
   };
 
   configureFlags = [
