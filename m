From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.redisvl: 0.32.0 -> 0.33.0
Date: Thu, 26 Nov 2026 14:40:53 +0000
Message-ID: <593662.patch.1d8a3066af3b@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/1d8a3066af3b18fae7c7090c36dac12b1496ca13
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144053.2vQ-bPvitKWk-rhZhVyg-Ilz90JyaI-rpd1GCCRu0mM@z>

---
 pkgs/development/python-modules/redisvl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redisvl/default.nix b/pkgs/development/python-modules/redisvl/default.nix
index a466b615a6e3..c1e3d2e25503 100644
--- a/pkgs/development/python-modules/redisvl/default.nix
+++ b/pkgs/development/python-modules/redisvl/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "redisvl";
-  version = "0.32.0";
+  version = "0.33.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-vl-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GTjAJezmgEE8Z4pV4cqvbl4PjDqunZray36CiYiLST4=";
+    hash = "sha256-XtNmRTxGenHuT5nLFfDx1gc+Eje6bdSi8PTk0d5i9UU=";
   };
 
   build-system = [ hatchling ];
