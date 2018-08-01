From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sarasa-gothic: 0.5.2 -> 0.6.0
Date: Wed, 01 Aug 2018 03:58:14 +0000
Message-ID: <44286.patch.047c460bab3a@nixpkgs.nixlore.dev>
In-Reply-To: <44286@nixpkgs.nixlore.dev>
References: <44286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44286/commits/047c460bab3a3d5da50ca432c5368a1e35737b2c
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/sarasa-gothic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/sarasa-gothic/default.nix b/pkgs/data/fonts/sarasa-gothic/default.nix
index 0d0ff700a303..32de9798cf99 100644
--- a/pkgs/data/fonts/sarasa-gothic/default.nix
+++ b/pkgs/data/fonts/sarasa-gothic/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, p7zip }:
 
 stdenv.mkDerivation rec {
-  version = "0.5.2";
+  version = "0.6.0";
   name = "sarasa-gothic-${version}";
 
   package = fetchurl {
     url = "https://github.com/be5invis/Sarasa-Gothic/releases/download/v${version}/sarasa-gothic-ttf-${version}.7z";
-    sha256 = "18ycw57k7yhrbb8njzhzk6x32xnjal61wr48qxkqy4lh9zfy0p22";
+    sha256 = "00kyx03lpgycxaw0cyx96hhrx8gwkcmy3qs35q7r09y60vg5i0nv";
   };
 
   nativeBuildInputs = [ p7zip ];
