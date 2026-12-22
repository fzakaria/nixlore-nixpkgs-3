From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaggle: 2.2.5 -> 2.2.6
Date: Tue, 22 Dec 2026 00:54:28 +0000
Message-ID: <605786.patch.7624a14ad31a@nixpkgs.nixlore.dev>
In-Reply-To: <605786@nixpkgs.nixlore.dev>
References: <605786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605786/commits/7624a14ad31adc89f83e08022ba0b2fe99f3c321
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaggle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index 6d55cbba847f..c63dff120b60 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kaggle";
-  version = "2.2.5";
+  version = "2.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kaggle";
     repo = "kaggle-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ib63oB9wG3kGkkbdv30oYLERKWFRvpC+QuCpVDD6DfA=";
+    hash = "sha256-8yWtdh/xjlin4BdhTZkmot2p66jNdUGrXs2bmhOHJEE=";
   };
 
   build-system = [ hatchling ];
