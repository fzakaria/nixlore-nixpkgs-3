From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opower: 0.25.0 -> 0.25.1
Date: Wed, 23 Dec 2026 11:20:48 +0000
Message-ID: <606358.patch.baac97b48efe@nixpkgs.nixlore.dev>
In-Reply-To: <606358@nixpkgs.nixlore.dev>
References: <606358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606358/commits/baac97b48efe680be50207a081ea1c14f1034934
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opower/default.nix b/pkgs/development/python-modules/opower/default.nix
index 9027112cbef1..c8fd68fd755f 100644
--- a/pkgs/development/python-modules/opower/default.nix
+++ b/pkgs/development/python-modules/opower/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opower";
-  version = "0.25.0";
+  version = "0.25.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "opower";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YHNgRnXw8K+ruiIEnrB5KnX1KZrM+NX25Yzk3ctfRS0=";
+    hash = "sha256-PVZhnhQFLrDp/GkPiYXc2D00ZgVFw9iGn9fq+GHsjwk=";
   };
 
   build-system = [ setuptools ];
