From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coffea: 2026.11.0 -> 2026.12.0
Date: Wed, 16 Dec 2026 10:07:34 +0000
Message-ID: <603132.patch.436b4099ca4f@nixpkgs.nixlore.dev>
In-Reply-To: <603132@nixpkgs.nixlore.dev>
References: <603132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603132/commits/436b4099ca4fc2dead93f6d4afcb42e70c30341d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/coffea/compare/v2026.11.0...v2026.12.0

Changelog: https://github.com/scikit-hep/coffea/releases/tag/v2026.12.0
---
 pkgs/development/python-modules/coffea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index b7fabb29bc96..c22ddd61bddb 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -44,14 +44,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coffea";
-  version = "2026.11.0";
+  version = "2026.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "coffea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LYfZR36HEmNrv4iB0CDdrFz5d5tlVAT5OvcyXPxLsxI=";
+    hash = "sha256-UseZ9Ek3NuIQquZJYfHdyMuMxDIW3TBSPfxjR7bXNkI=";
   };
 
   build-system = [
