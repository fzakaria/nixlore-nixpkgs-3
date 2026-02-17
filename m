From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pbs-installer: 2026.12.01 -> 2026.12.15
Date: Tue, 17 Feb 2026 07:06:25 +0000
Message-ID: <491308.patch.40014a9c490a@nixpkgs.nixlore.dev>
In-Reply-To: <491308@nixpkgs.nixlore.dev>
References: <491308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491308/commits/40014a9c490aa45abdc8c4ea575d90eed661b611
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pbs-installer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pbs-installer/default.nix b/pkgs/development/python-modules/pbs-installer/default.nix
index 983c7fdac6eb..d3b895108e29 100644
--- a/pkgs/development/python-modules/pbs-installer/default.nix
+++ b/pkgs/development/python-modules/pbs-installer/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pbs-installer";
-  version = "2026.12.01";
+  version = "2026.12.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frostming";
     repo = "pbs-installer";
     tag = version;
-    hash = "sha256-gixZC5Cleb78jMmXXJ7sRkfRqgwghYdJ1gHUXfKt6EE=";
+    hash = "sha256-/M8lB6JfRt7HboPjFtnDHW6L2Nz6epnMJBq+OSuzF/g=";
   };
 
   build-system = [ pdm-backend ];
