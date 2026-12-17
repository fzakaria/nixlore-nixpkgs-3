From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecracker: 1.18.0 -> 1.19.0
Date: Thu, 17 Dec 2026 13:20:20 +0000
Message-ID: <603767.patch.138975410905@nixpkgs.nixlore.dev>
In-Reply-To: <603767@nixpkgs.nixlore.dev>
References: <603767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603767/commits/138975410905729ad4087905e83b2be9020ced28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firecracker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
index 93e1ea272ab3..de60127ccc96 100644
--- a/pkgs/by-name/fi/firecracker/package.nix
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "firecracker";
-  version = "1.18.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "firecracker-microvm";
     repo = "firecracker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JA9NjEYOVegrRJqOtyMqB/hrkhRggg3CpcDyXLYlfq0=";
+    hash = "sha256-l8BO+2YhKeuTTX1NE0wAftTPoUVJtvDZvYKciXyhYRs=";
   };
 
-  cargoHash = "sha256-H0yQFvaQvmPZsSebO3LO/69n4re55s0BweJHX+FRN80=";
+  cargoHash = "sha256-oweEZVCjFQ51LWX/WNH2z/UkdqjK/wQklIpoLEceGdM=";
 
   # For cpu-template-helper: patch build.rs to use stdenv's cc which ensures the correct compiler is used across all stdenv's.
   #
