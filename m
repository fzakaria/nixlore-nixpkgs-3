From: "Kevin Deldycke" <kevin@deldycke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.click-extra: 10.3.1 -> 10.5.0
Date: Tue, 22 Dec 2026 17:28:58 +0000
Message-ID: <606043.patch.5d08f29cafd4@nixpkgs.nixlore.dev>
In-Reply-To: <606043@nixpkgs.nixlore.dev>
References: <606043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606043/commits/5d08f29cafd48c57a28e610b781e42dd2f0e9dbf
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kdeldycke/click-extra/releases/tag/v10.5.0
---
 pkgs/development/python-modules/click-extra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click-extra/default.nix b/pkgs/development/python-modules/click-extra/default.nix
index 4d882d8f9325..544026b76925 100644
--- a/pkgs/development/python-modules/click-extra/default.nix
+++ b/pkgs/development/python-modules/click-extra/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "click-extra";
-  version = "10.3.1";
+  version = "10.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kdeldycke";
     repo = "click-extra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H5KNfhl4DtAkoe0Yo9F158m7ivnCU0B6t7Ngm8Wxtbk=";
+    hash = "sha256-ON4kVyy0LcGsloQSqSLF/Dr4GH7mXH0DA8SMEJUgmSg=";
   };
 
   build-system = [ uv-build ];
