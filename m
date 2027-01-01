From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bdffont: 0.0.42 -> 0.0.43
Date: Fri, 01 Jan 2027 19:51:34 +0000
Message-ID: <610258.patch.6ad9ed90ccda@nixpkgs.nixlore.dev>
In-Reply-To: <610258@nixpkgs.nixlore.dev>
References: <610258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610258/commits/6ad9ed90ccda20219f689b23e431cb7b10b3f2ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bdffont/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bdffont/default.nix b/pkgs/development/python-modules/bdffont/default.nix
index b18ef48be928..1dafb104f979 100644
--- a/pkgs/development/python-modules/bdffont/default.nix
+++ b/pkgs/development/python-modules/bdffont/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bdffont";
-  version = "0.0.42";
+  version = "0.0.43";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TakWolf";
     repo = "bdffont-python";
     tag = finalAttrs.version;
-    hash = "sha256-PV383Da/yAtpfoBm7nj3l+EgZ8kt9AI/XAn1aNIh0+M=";
+    hash = "sha256-ybpPBBm2gDYik7pgC2mno3/mTLiaRQ8TLJWtrrFKDJk=";
   };
 
   build-system = [ uv-build ];
