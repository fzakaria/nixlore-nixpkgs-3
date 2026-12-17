From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bacpypes3: 0.1.1 -> 0.2.0
Date: Thu, 17 Dec 2026 08:35:22 +0000
Message-ID: <603581.patch.2b6ecb8d5b49@nixpkgs.nixlore.dev>
In-Reply-To: <603581@nixpkgs.nixlore.dev>
References: <603581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603581/commits/2b6ecb8d5b4968b4b43627aaf33d253351ec6af1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JoelBender/bacpypes3/compare/v0.1.1...v0.2.0

Changelog: https://github.com/JoelBender/bacpypes3/releases/tag/v0.2.0
---
 pkgs/development/python-modules/bacpypes3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bacpypes3/default.nix b/pkgs/development/python-modules/bacpypes3/default.nix
index c7a11688ce11..39aba0e9dd35 100644
--- a/pkgs/development/python-modules/bacpypes3/default.nix
+++ b/pkgs/development/python-modules/bacpypes3/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bacpypes3";
-  version = "0.1.1";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JoelBender";
     repo = "bacpypes3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rFNNGxUdIVxg9krWCTAEyh3/V15H4Yyq717N5S8o+SU=";
+    hash = "sha256-Abh/d1X04ujhZ014A03pYk8yez/Rs50w64ULqnX78VE=";
   };
 
   build-system = [ hatchling ];
