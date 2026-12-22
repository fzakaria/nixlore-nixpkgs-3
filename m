From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arviz: 1.3.0 -> 1.4.0
Date: Tue, 22 Dec 2026 10:00:47 +0000
Message-ID: <605936.patch.a252a76fdd2d@nixpkgs.nixlore.dev>
In-Reply-To: <605936@nixpkgs.nixlore.dev>
References: <605936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605936/commits/a252a76fdd2dc580f958ed6e0ef8f63bdfa5174d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz/compare/v1.3.0...v1.4.0

Changelog: https://github.com/arviz-devs/arviz/blob/v1.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/arviz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 261592a6644d..d2f37caf10d3 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "arviz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YQ+0dUXl432cTtBJCNzekHtTiA+c25Q/1P2iqHj+TXk=";
+    hash = "sha256-RudVwM+DagiBOjbR+g8HtL8z+MBdJZuQ9gKPF2PjueU=";
   };
 
   build-system = [
