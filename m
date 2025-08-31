From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pika: 1.5.1 -> 1.5.2
Date: Sun, 31 Aug 2025 14:45:17 +0000
Message-ID: <438934.patch.d66cc4807049@nixpkgs.nixlore.dev>
In-Reply-To: <438934@nixpkgs.nixlore.dev>
References: <438934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438934/commits/d66cc4807049e291d069a543184b084c3a4f6ec3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250831144517.PiJf70HpatkIhdq4QhNLdKmeBjxMiG7O9yRiL5xCG8M@z>

---
 pkgs/development/python-modules/pika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pika/default.nix b/pkgs/development/python-modules/pika/default.nix
index 0c39403099b4..2751f0d03fe5 100644
--- a/pkgs/development/python-modules/pika/default.nix
+++ b/pkgs/development/python-modules/pika/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "pika";
-  version = "1.5.1";
+  version = "1.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pika";
     repo = "pika";
     tag = version;
-    hash = "sha256-PEQEIQdl1Aztiho6mYLGsA3iZE+6vBOfwYCm8GBhr8g=";
+    hash = "sha256-ucZj8hSTDo9mRrzHY6HAM9bD7zbfMw82+RBVF7J7tdU=";
   };
 
   nativeBuildInputs = [ setuptools ];
