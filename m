From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.230 -> 3.1.231
Date: Mon, 21 Dec 2026 22:54:52 +0000
Message-ID: <605749.patch.6e43d880cb0d@nixpkgs.nixlore.dev>
In-Reply-To: <605749@nixpkgs.nixlore.dev>
References: <605749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605749/commits/6e43d880cb0d77a045dc8338a030e1e099d9bc5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 85fa5fa4792f..46e44b1d4f2e 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.230";
+  version = "3.1.231";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-Nf8Iaq9USVwJwkQR/k/ltfF1hU7jaYK9geuyVevyUsE=";
+    hash = "sha256-V7Z6+JAzzg/0k64HRdxOknXn5yc1MZSq+sU8unWOKt4=";
   };
 
   build-system = [ setuptools ];
