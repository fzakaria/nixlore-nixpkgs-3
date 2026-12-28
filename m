From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ezminc: 2.2.00-unstable-2023-10-06 -> 2.2.00-unstable-2025-05-06
Date: Mon, 28 Dec 2026 14:40:30 +0000
Message-ID: <608518.patch.a56fe05d2c0b@nixpkgs.nixlore.dev>
In-Reply-To: <608518@nixpkgs.nixlore.dev>
References: <608518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608518/commits/a56fe05d2c0bd0ef25502aa22810538700c322ec
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for c++17
---
 pkgs/by-name/ez/ezminc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ez/ezminc/package.nix b/pkgs/by-name/ez/ezminc/package.nix
index e2e33b5c5d58..c5e2f38c6850 100644
--- a/pkgs/by-name/ez/ezminc/package.nix
+++ b/pkgs/by-name/ez/ezminc/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "EZminc";
-  version = "2.2.00-unstable-2023-10-06";
+  version = "2.2.00-unstable-2025-05-06";
 
   src = fetchFromGitHub {
     owner = "BIC-MNI";
     repo = "EZminc";
-    rev = "5fdf112e837000d155891e423041d7065ea13c3f";
-    hash = "sha256-0KdFIWRHnIHrau0ysGMVpg3oz01UdIvna1y2I4YEWJw=";
+    rev = "93b347fa88ab2292a6aa557f77e06b3d3aeb8c98"; # ITK5 branch
+    hash = "sha256-oSR5IlAYvBYwnaHRDxnmjkWMXerOITlOPyIgj4nubeU=";
   };
 
   postPatch = ''
