From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enzyme: 0.0.318 -> 0.0.323
Date: Wed, 30 Dec 2026 03:54:14 +0000
Message-ID: <609263.patch.437b570350c6@nixpkgs.nixlore.dev>
In-Reply-To: <609263@nixpkgs.nixlore.dev>
References: <609263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609263/commits/437b570350c6d507fcd1aa2c45c4834b3728f16b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enzyme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
index 87b2fc9fbaa5..9005835d3878 100644
--- a/pkgs/by-name/en/enzyme/package.nix
+++ b/pkgs/by-name/en/enzyme/package.nix
@@ -7,13 +7,13 @@
 }:
 llvmPackages.stdenv.mkDerivation rec {
   pname = "enzyme";
-  version = "0.0.318";
+  version = "0.0.323";
 
   src = fetchFromGitHub {
     owner = "EnzymeAD";
     repo = "Enzyme";
     rev = "v${version}";
-    hash = "sha256-+1P+hRAkoR4ORcKI06GiysKNvlv6ur7sFClKYWTsTSo=";
+    hash = "sha256-iDGhECp3amqqee2BIgRw+w1O8hvio+7t5zmF8wfitkk=";
   };
 
   postPatch = ''
