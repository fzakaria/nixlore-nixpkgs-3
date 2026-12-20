From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.std-uritemplate: 2.0.13 -> 2.1.0
Date: Sun, 20 Dec 2026 11:30:01 +0000
Message-ID: <605035.patch.efff7b9dc9b0@nixpkgs.nixlore.dev>
In-Reply-To: <605035@nixpkgs.nixlore.dev>
References: <605035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605035/commits/efff7b9dc9b06515da180f253593309a049073bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220113001.Rz6aYMiy7nw6q5N5cPLn9fy8LlnU5h-GXwyVRISU4-Q@z>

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
