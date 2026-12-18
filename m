From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyportainer: 1.0.53 -> 1.1.1
Date: Fri, 18 Dec 2026 10:35:39 +0000
Message-ID: <604143.patch.5a3c04f275ca@nixpkgs.nixlore.dev>
In-Reply-To: <604143@nixpkgs.nixlore.dev>
References: <604143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604143/commits/5a3c04f275ca6004627a3be0e91151e083f49635
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyportainer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyportainer/default.nix b/pkgs/development/python-modules/pyportainer/default.nix
index 7be0b6552805..b16e26e711e9 100644
--- a/pkgs/development/python-modules/pyportainer/default.nix
+++ b/pkgs/development/python-modules/pyportainer/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyportainer";
-  version = "1.0.53";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "erwindouna";
     repo = "pyportainer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E7SfK4lGSDGQlmMQEbaAElXRuBrWyF6afN+RMh9tWB0=";
+    hash = "sha256-qTPjuZYcxu7ZQ7PtagMmfsnCPqQjuA5jLqOFLjrFdkw=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
