From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-bigtable: 2.51.1 -> 2.52.0
Date: Thu, 17 Dec 2026 10:11:13 +0000
Message-ID: <603620.patch.53eaf72d06c3@nixpkgs.nixlore.dev>
In-Reply-To: <603620@nixpkgs.nixlore.dev>
References: <603620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603620/commits/53eaf72d06c3253ba7595ae3309e176cd8438b79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-bigtable/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-bigtable/default.nix b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
index 100c8b3f8028..9bba2dad7e2b 100644
--- a/pkgs/development/python-modules/google-cloud-bigtable/default.nix
+++ b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
@@ -33,13 +33,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-bigtable";
-  version = "2.51.1";
+  version = "2.52.0";
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-bigtable-v${finalAttrs.version}";
-    hash = "sha256-a19pjYs296/fuCMtrm/cYjET7Z3nnmAj11BYiHQRe5U=";
+    hash = "sha256-KHLsTzNt09R7LfjdGpyIlxYY5Wd2d/9/LdwEf/VL50A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-bigtable";
