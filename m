From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpyro: 0.22.0 -> 0.23.0
Date: Tue, 22 Dec 2026 23:21:25 +0000
Message-ID: <606202.patch.2a79ce1f3389@nixpkgs.nixlore.dev>
In-Reply-To: <606202@nixpkgs.nixlore.dev>
References: <606202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606202/commits/2a79ce1f3389f76963a15d784d587a7095f43cd3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyro-ppl/numpyro/compare/0.22.0...0.23.0

Changelog: https://github.com/pyro-ppl/numpyro/releases/tag/0.23.0
---
 pkgs/development/python-modules/numpyro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index cbc3e1e55574..327c764ad8c6 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "numpyro";
-  version = "0.22.0";
+  version = "0.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyro-ppl";
     repo = "numpyro";
     tag = finalAttrs.version;
-    hash = "sha256-aUd3u/fEMMSTPFyRJgalVTETG561AgJmGhJl2C3lMSw=";
+    hash = "sha256-VAs38WrRnyRAziWruq7YkMB6JzMX9NXXARW+iMeo3ZA=";
   };
 
   build-system = [ setuptools ];
