From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-resource-path: 1.5.0 -> 1.6.0
Date: Mon, 21 Dec 2026 00:01:58 +0000
Message-ID: <605267.patch.583acfcb8cfd@nixpkgs.nixlore.dev>
In-Reply-To: <605267@nixpkgs.nixlore.dev>
References: <605267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605267/commits/583acfcb8cfd980b02e016a79e05ebed98fa6239
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-resource-path/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-resource-path/default.nix b/pkgs/development/python-modules/pytest-resource-path/default.nix
index 37ea36285457..336a03b538e4 100644
--- a/pkgs/development/python-modules/pytest-resource-path/default.nix
+++ b/pkgs/development/python-modules/pytest-resource-path/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-resource-path";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yukihiko-shinoda";
     repo = "pytest-resource-path";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y/mB5Gmkt3Rt8rRBOFZrWIREnpEiSxf/MChqymXDNws=";
+    hash = "sha256-iFtAGhpq8AZXM3bC2ftg78F7r7B2k1FRj626/VaeP48=";
   };
 
   build-system = [ setuptools ];
