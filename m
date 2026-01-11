From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.std-uritemplate: 2.0.13 -> 2.1.0
Date: Sun, 11 Jan 2026 05:18:26 +0000
Message-ID: <478929.patch.4f7a75a2a5b8@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/4f7a75a2a5b81f3d5ef7c5ff16c3bd5e9e4b1a84
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/std-uritemplate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/std-uritemplate/default.nix b/pkgs/development/python-modules/std-uritemplate/default.nix
index 1d3a5248f904..79c24a14629f 100644
--- a/pkgs/development/python-modules/std-uritemplate/default.nix
+++ b/pkgs/development/python-modules/std-uritemplate/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "std-uritemplate";
-  version = "2.0.13";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "std_uritemplate";
     inherit (finalAttrs) version;
-    hash = "sha256-rNuN8oCYZXJXKkOId6kKJDE2BCpzeRUtOy4FvWUH+Yk=";
+    hash = "sha256-Qh3gmkKq4PcRPLBPcgpNvb8h3OPrKMxJN7DLdvHh81A=";
   };
 
   build-system = [ poetry-core ];
