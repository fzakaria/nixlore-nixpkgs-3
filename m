From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.corefreq: 2.1.2 -> 2.1.7
Date: Sat, 19 Dec 2026 17:27:47 +0000
Message-ID: <604737.patch.51d6efdbe726@nixpkgs.nixlore.dev>
In-Reply-To: <604737@nixpkgs.nixlore.dev>
References: <604737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604737/commits/51d6efdbe72625cf128fd80624141d97c8ced61e
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/corefreq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/corefreq/default.nix b/pkgs/os-specific/linux/corefreq/default.nix
index ab06055f55f7..59f404519d63 100644
--- a/pkgs/os-specific/linux/corefreq/default.nix
+++ b/pkgs/os-specific/linux/corefreq/default.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "corefreq";
-  version = "2.1.2";
+  version = "2.1.7";
 
   src = fetchFromGitHub {
     owner = "cyring";
     repo = "CoreFreq";
     tag = finalAttrs.version;
-    hash = "sha256-nCkQ03/h3uP0KcX1sTaOdaB1Eh9tBZgLnJu8AoRAa04=";
+    hash = "sha256-jZDpK90uUBCp/toi3Ni/yJY1oH3ObaJIUYjr0HD5aME=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
