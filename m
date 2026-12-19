From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyhive-integration: 1.0.10 -> 1.0.11
Date: Sat, 19 Dec 2026 04:05:59 +0000
Message-ID: <604508.patch.c06e8123945a@nixpkgs.nixlore.dev>
In-Reply-To: <604508@nixpkgs.nixlore.dev>
References: <604508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604508/commits/c06e8123945a59c37e7ac56091bee056fb9c1f6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyhive-integration/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhive-integration/default.nix b/pkgs/development/python-modules/pyhive-integration/default.nix
index ed3d31478785..04844ade4e90 100644
--- a/pkgs/development/python-modules/pyhive-integration/default.nix
+++ b/pkgs/development/python-modules/pyhive-integration/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyhive-integration";
-  version = "1.0.10";
+  version = "1.0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Pyhass";
     repo = "Pyhive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WGEwmvoUWo3T0A5QBkmomAMMfAEkGOtMZ2938GeOw1Y=";
+    hash = "sha256-qzYpensZontOTliDW6RCuy6MMmkBGJkZhhWr1nUAIR4=";
   };
 
   pythonRemoveDeps = [ "pre-commit" ];
