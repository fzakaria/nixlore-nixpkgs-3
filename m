From: "Patrick Hilhorst" <patrickhilhorst97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixed spaces
Date: Tue, 05 Dec 2017 16:44:07 +0000
Message-ID: <32353.patch.388a2db887ff@nixpkgs.nixlore.dev>
In-Reply-To: <32353@nixpkgs.nixlore.dev>
References: <32353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32353/commits/388a2db887ff3e67accae679a41518372eb75109
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vivaldi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index 96f819621e14..00db16a8cf16 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -14,11 +14,11 @@ stdenv.mkDerivation rec {
   name = "${product}-${version}";
   product = "vivaldi";
   version = "1.13.1008.34-1";
- 
+
   src = fetchurl {
     url = "https://downloads.vivaldi.com/stable/${product}-stable_${version}_amd64.deb";
     sha256 = "18p5n87n5rkd6dhdsf2lvcyhg6ipn0k4p6a79dy93vsgjmk4bvw2";
-   };
+  };
 
   unpackPhase = ''
     ar vx ${src}
