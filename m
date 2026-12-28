From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pulseaudio: 0.1.5 -> 0.1.6
Date: Mon, 28 Dec 2026 20:54:59 +0000
Message-ID: <608662.patch.8788c2eb8bdf@nixpkgs.nixlore.dev>
In-Reply-To: <608662@nixpkgs.nixlore.dev>
References: <608662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608662/commits/8788c2eb8bdf1a85a8cf731b1a0e3c49f4299ad5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4e1c8a8e0d2f65ebc136aa54497ecbb9fde37fa)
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
