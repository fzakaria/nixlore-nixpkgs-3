From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyformlang: 1.0.11 -> 1.0.13
Date: Tue, 15 Dec 2026 19:34:41 +0000
Message-ID: <602916.patch.3a2f327647b6@nixpkgs.nixlore.dev>
In-Reply-To: <602916@nixpkgs.nixlore.dev>
References: <602916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602916/commits/3a2f327647b6fbf5b9f77ad9943ce471a134a567
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyformlang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyformlang/default.nix b/pkgs/development/python-modules/pyformlang/default.nix
index a706658a2b05..5edde246d345 100644
--- a/pkgs/development/python-modules/pyformlang/default.nix
+++ b/pkgs/development/python-modules/pyformlang/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyformlang";
-  version = "1.0.11";
+  version = "1.0.13";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-4pLsi5z6ZMJrWS+vm3z8csT0sOsNUz8EWkYGHnXFzpk=";
+    hash = "sha256-jmBsqdzHh3DvKghQAtGK85Q9gNOaO4ebe2tnKj4woGk=";
   };
 
   build-system = [
