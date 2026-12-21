From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] gcx: 1.10.0 -> 1.12.0
Date: Mon, 21 Dec 2026 21:34:25 +0000
Message-ID: <605724.patch.86d915eb660b@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/86d915eb660b74476cae1cb301529aac60c298c3
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
index 00ab7e53990f..c3fc5b72fd95 100644
--- a/pkgs/by-name/gc/gcx/package.nix
+++ b/pkgs/by-name/gc/gcx/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gcx";
-  version = "1.10.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "gcx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZyFyQYhNaGbSetr/tlq0/Nb+huAfP77YoE9bb+CxKyo=";
+    hash = "sha256-YiyJFFTlMKm+ZylRYOEgPlYv/bA3t3d9W1HplhqeJr4=";
   };
 
-  vendorHash = "sha256-wSOtTuEuY0yxBM/hCkndLiFWZhxstcsDyic65wrBWak=";
+  vendorHash = "sha256-7qrfL4YBasyyj0xoRZ2yK9DqnQnTAE5P0dkKZ7gNol4=";
 
   subPackages = [ "cmd/gcx" ];
 
