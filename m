From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pulseaudio: 0.1.5 -> 0.1.6
Date: Thu, 24 Dec 2026 19:49:23 +0000
Message-ID: <607009.patch.a4e1c8a8e0d2@nixpkgs.nixlore.dev>
In-Reply-To: <607009@nixpkgs.nixlore.dev>
References: <607009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607009/commits/a4e1c8a8e0d2f65ebc136aa54497ecbb9fde37fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pulseaudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pulseaudio/default.nix b/pkgs/development/ocaml-modules/pulseaudio/default.nix
index efb893e5fa1d..ad4ae558b8cf 100644
--- a/pkgs/development/ocaml-modules/pulseaudio/default.nix
+++ b/pkgs/development/ocaml-modules/pulseaudio/default.nix
@@ -9,13 +9,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "pulseaudio";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-pulseaudio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eG2HS5g3ycDftRDyXGBwPJE7VRnLXNUgcEgNfVm//ds=";
+    hash = "sha256-0A3mYH+gDI37RgPdNbZ8WIapTyR6WpAQ/JTNyElvBGM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
