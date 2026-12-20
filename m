From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-sbom: update meta.changelog
Date: Sun, 20 Dec 2026 03:57:56 +0000
Message-ID: <604927.patch.a0fab6001164@nixpkgs.nixlore.dev>
In-Reply-To: <604927@nixpkgs.nixlore.dev>
References: <604927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604927/commits/a0fab60011648839c05f1b7df9b1d988a89e2b24
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-sbom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-sbom/default.nix b/pkgs/development/python-modules/python-sbom/default.nix
index a766ffca125d..91d69406c173 100644
--- a/pkgs/development/python-modules/python-sbom/default.nix
+++ b/pkgs/development/python-modules/python-sbom/default.nix
@@ -123,7 +123,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "python_sbom" ];
 
   meta = {
-    changelog = "https://github.com/tox-dev/python-sbom/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/tox-dev/python-sbom/blob/${finalAttrs.src.rev}/docs/changelog.rst";
     description = "SBOMs for Python distributions: write PEP 770 CycloneDX SBOMs into wheels";
     homepage = "https://github.com/tox-dev/python-sbom";
     license =
