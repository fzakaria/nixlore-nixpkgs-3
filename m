From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.biopython: 1.88 -> 1.89
Date: Thu, 24 Dec 2026 02:07:54 +0000
Message-ID: <606745.patch.ec9cf41c40d1@nixpkgs.nixlore.dev>
In-Reply-To: <606745@nixpkgs.nixlore.dev>
References: <606745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606745/commits/ec9cf41c40d11a26b6a892b3463d0f3bf54ebfa8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biopython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/biopython/default.nix b/pkgs/development/python-modules/biopython/default.nix
index 2a6fe9ddcaae..a37c23aca52b 100644
--- a/pkgs/development/python-modules/biopython/default.nix
+++ b/pkgs/development/python-modules/biopython/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "biopython";
-  version = "1.88";
+  version = "1.89";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mqoxwL2k0Fn3su4Av9tcu3Ot4wV6pLc3p8wBhwkdBxo=";
+    hash = "sha256-0cviE24UyrZ4ronUdliT3RVaAlDcO7C0LdpaMhQYKCA=";
   };
 
   build-system = [ setuptools ];
