From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-markdown-math: 0.9 -> 0.10
Date: Sat, 19 Dec 2026 21:30:15 +0000
Message-ID: <604807.patch.930c966f0adb@nixpkgs.nixlore.dev>
In-Reply-To: <604807@nixpkgs.nixlore.dev>
References: <604807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604807/commits/930c966f0adbdb62024836f1ae57d1496e5f6a86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219213015.3FS0lcTh4hYU8w2n8_Bf2qxOl9mDfWWzDiw5AC9p8OM@z>

---
 .../python-modules/python-markdown-math/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-markdown-math/default.nix b/pkgs/development/python-modules/python-markdown-math/default.nix
index a5f42e85901f..9e4be0a4d5a3 100644
--- a/pkgs/development/python-modules/python-markdown-math/default.nix
+++ b/pkgs/development/python-modules/python-markdown-math/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "python-markdown-math";
-  version = "0.9";
+  version = "0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitya57";
     repo = "python-markdown-math";
     tag = version;
-    hash = "sha256-m/i43lvOehZSazHXhoAZTRSB5BQgn2VFjXADxSKeXfs=";
+    hash = "sha256-mNea/gk6WHpdEbkt11QYRyrKFwgYlKbssCO4TDrNIy0=";
   };
 
   build-system = [ setuptools ];
