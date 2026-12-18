From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioproxmox: 0.2.1 -> 0.2.3
Date: Fri, 18 Dec 2026 19:03:32 +0000
Message-ID: <604353.patch.87f00efed8af@nixpkgs.nixlore.dev>
In-Reply-To: <604353@nixpkgs.nixlore.dev>
References: <604353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604353/commits/87f00efed8af5570410c49a718b32d3cf9dae7d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioproxmox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioproxmox/default.nix b/pkgs/development/python-modules/aioproxmox/default.nix
index b28c698941c3..60c133e75bb1 100644
--- a/pkgs/development/python-modules/aioproxmox/default.nix
+++ b/pkgs/development/python-modules/aioproxmox/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioproxmox";
-  version = "0.2.1";
+  version = "0.2.3";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "compatech";
     repo = "aioproxmox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-atqcJZUF4gbRXXah4V4wVm4MidPEbvPHqkWP8Ay4yCM=";
+    hash = "sha256-5hgoKZceiUu1fs64F3eo/A5rp7sC+geTTb+EOf4gWDE=";
   };
 
   postPatch = ''
