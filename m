From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.mushroom: 5.5.0 -> 5.5.1
Date: Wed, 23 Dec 2026 15:19:40 +0000
Message-ID: <606512.patch.d3fec15e4934@nixpkgs.nixlore.dev>
In-Reply-To: <606512@nixpkgs.nixlore.dev>
References: <606512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606512/commits/d3fec15e4934a6ccef3b262e7cfb50d006ddfac3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/mushroom/package.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
index 8e358be37087..b7d43419d651 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "mushroom";
-  version = "5.5.0";
+  version = "5.5.1";
 
   src = fetchFromGitHub {
     owner = "piitaya";
     repo = "lovelace-mushroom";
     rev = "v${version}";
-    hash = "sha256-SbtHzvdq77tHX9CL4RgAQJdMgfj0vpW1AScNJbxBgMQ=";
+    hash = "sha256-V4QizlAt6owxSPpLkDMYGjMQ9IVNkG0mg5sMvcMpA+8=";
   };
 
-  npmDepsHash = "sha256-+Tecdj5aQfp91i6wWQpBb3oNP6ARRdUeUcGwdpR+Nz4=";
+  npmDepsHash = "sha256-ll7eWJoOaDOX3NgfcvHGFZwDCtGrUUFPao9rrcdL0y4=";
 
   installPhase = ''
     runHook preInstall
