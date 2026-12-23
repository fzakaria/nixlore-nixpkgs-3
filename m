From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-testinfra: 10.2.2 -> 11.0.0
Date: Wed, 23 Dec 2026 11:25:32 +0000
Message-ID: <606364.patch.03669835306d@nixpkgs.nixlore.dev>
In-Reply-To: <606364@nixpkgs.nixlore.dev>
References: <606364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606364/commits/03669835306d00a32b9825fc18056036b1218059
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-testinfra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-testinfra/default.nix b/pkgs/development/python-modules/pytest-testinfra/default.nix
index de2bfe9befc7..7c7bc5f44106 100644
--- a/pkgs/development/python-modules/pytest-testinfra/default.nix
+++ b/pkgs/development/python-modules/pytest-testinfra/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "pytest-testinfra";
-  version = "10.2.2";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pytest_testinfra";
     inherit version;
-    hash = "sha256-U3/V64jaYYwfRhJIqiBZTPjURRLoUZsjmDfoOHXh6c0=";
+    hash = "sha256-cV2pN39lyVG9HUfXOxKigyga1pR7KwpqWP3InrO+lZ4=";
   };
 
   build-system = [
