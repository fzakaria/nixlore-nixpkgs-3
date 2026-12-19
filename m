From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-firestore: 2.34.2 -> 2.34.3
Date: Sat, 19 Dec 2026 18:36:41 +0000
Message-ID: <604754.patch.b9cbb19e4aa1@nixpkgs.nixlore.dev>
In-Reply-To: <604754@nixpkgs.nixlore.dev>
References: <604754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604754/commits/b9cbb19e4aa15f997bdc56b0579b6fa85813584f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-firestore/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-firestore/default.nix b/pkgs/development/python-modules/google-cloud-firestore/default.nix
index 1a63a94c1a84..857c66695892 100644
--- a/pkgs/development/python-modules/google-cloud-firestore/default.nix
+++ b/pkgs/development/python-modules/google-cloud-firestore/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-firestore";
-  version = "2.34.2";
+  version = "2.34.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-firestore-v${finalAttrs.version}";
-    hash = "sha256-mfJfy5CVIHdLu9vkim5q6hoLvE/kWJc4CvaC6GCYN9I=";
+    hash = "sha256-1ld7lCTsOh16cHlwSYh9nbipX47b5evqEypwPWOef7c=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-firestore";
