From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.microsoft-kiota-serialization-json: 1.19.0 -> 1.19.1
Date: Mon, 14 Dec 2026 05:39:34 +0000
Message-ID: <602192.patch.6ea7052cece9@nixpkgs.nixlore.dev>
In-Reply-To: <602192@nixpkgs.nixlore.dev>
References: <602192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602192/commits/6ea7052cece9153910091a73a3c95c8b42f91fac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../microsoft-kiota-serialization-json/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-json/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-json/default.nix
index 4efda9591a6f..1eb54ab62a68 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-json/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-json/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "microsoft-kiota-serialization-json";
-  version = "1.19.0";
+  version = "1.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "kiota-python";
     tag = "microsoft-kiota-serialization-json-v${finalAttrs.version}";
-    hash = "sha256-6+4QSiEkf5C5qdCQZeGpFXiiI/8r5vcymLsOq3AvQOo=";
+    hash = "sha256-q2+JjMZ8D7+L0WsU52I3H62bjGAd2lSnERm4nM9Fmxg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/serialization/json/";
