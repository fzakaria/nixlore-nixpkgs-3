From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-aiplatform: 2.12.0 -> 2.13.0
Date: Thu, 17 Dec 2026 09:11:37 +0000
Message-ID: <603598.patch.20a5d96ff766@nixpkgs.nixlore.dev>
In-Reply-To: <603598@nixpkgs.nixlore.dev>
References: <603598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603598/commits/20a5d96ff766b596e52b4e6631fa91baa2316eac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/python-aiplatform/compare/v2.12.0...v2.13.0

Changelog: https://github.com/googleapis/python-aiplatform/blob/refs/tags/v2.13.0/CHANGELOG.md
---
 .../python-modules/google-cloud-aiplatform/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
index 7a5e5fe9d069..1f9c482ceef0 100644
--- a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
+++ b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-aiplatform";
-  version = "2.12.0";
+  version = "2.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-aiplatform";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HCiw70+KGEzT5c9vXCXvmoxSJAENvJNBO8Uu0QgAVrM=";
+    hash = "sha256-cRlSzfaDk4CQXP1kDMLrKR6/V7iOdL7SofZtKWDLZzI=";
   };
 
   build-system = [ setuptools ];
