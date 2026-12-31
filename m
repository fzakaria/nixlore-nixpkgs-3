From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/74] python3Packages.aioproxmox: 0.2.3 -> 0.3.1
Date: Thu, 31 Dec 2026 04:00:50 +0000
Message-ID: <609704.patch.3c5273936928@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/3c52739369286546db55bbf4ca7ad271ca524d7d
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioproxmox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioproxmox/default.nix b/pkgs/development/python-modules/aioproxmox/default.nix
index 60c133e75bb1..73e16a46706d 100644
--- a/pkgs/development/python-modules/aioproxmox/default.nix
+++ b/pkgs/development/python-modules/aioproxmox/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioproxmox";
-  version = "0.2.3";
+  version = "0.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "compatech";
     repo = "aioproxmox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5hgoKZceiUu1fs64F3eo/A5rp7sC+geTTb+EOf4gWDE=";
+    hash = "sha256-5JHnZxcGhgsapPZhyAxjXl5Qwqh39BYieRPwanLB9kA=";
   };
 
   postPatch = ''
