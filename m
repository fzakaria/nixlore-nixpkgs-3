From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arc4: 0.6.0 -> 0.6.1
Date: Tue, 29 Dec 2026 16:13:53 +0000
Message-ID: <608992.patch.1946f3b3afec@nixpkgs.nixlore.dev>
In-Reply-To: <608992@nixpkgs.nixlore.dev>
References: <608992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608992/commits/1946f3b3afec37ae14f4c2c2b187b05e4e610627
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arc4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arc4/default.nix b/pkgs/development/python-modules/arc4/default.nix
index 25d5aedeb4bd..5b4d19b381bf 100644
--- a/pkgs/development/python-modules/arc4/default.nix
+++ b/pkgs/development/python-modules/arc4/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arc4";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "manicmaniac";
     repo = "arc4";
     tag = finalAttrs.version;
-    hash = "sha256-ynbJFkH/oRQqd0LMLC2b7MpkG8oSoE6gXoK8V+iM1r8=";
+    hash = "sha256-OmfgJqoKEJAxHxb4YycQSVfDpd4GJPnz8wDTfvwFAMs=";
   };
 
   build-system = [ setuptools ];
