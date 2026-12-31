From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohomeconnect: 0.43.0 -> 0.45.11
Date: Thu, 31 Dec 2026 21:00:29 +0000
Message-ID: <609956.patch.92f69e1501ac@nixpkgs.nixlore.dev>
In-Reply-To: <609956@nixpkgs.nixlore.dev>
References: <609956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609956/commits/92f69e1501ac0ca3c3eab5499691c0519bb22a4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohomeconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomeconnect/default.nix b/pkgs/development/python-modules/aiohomeconnect/default.nix
index 20df66893a06..0600bb25ca58 100644
--- a/pkgs/development/python-modules/aiohomeconnect/default.nix
+++ b/pkgs/development/python-modules/aiohomeconnect/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomeconnect";
-  version = "0.43.0";
+  version = "0.45.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MartinHjelmare";
     repo = "aiohomeconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bdvPYGHqi94BdHz8gwFkB6+Xw5PWMYAakOYEdXFZmMk=";
+    hash = "sha256-NYo7TSyG0B+18ygvWjXN68SHaCpYtxlUNCqssrzCYak=";
   };
 
   build-system = [ setuptools ];
