From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.microsoft-kiota-serialization-text: 1.19.0 -> 1.19.1
Date: Mon, 14 Dec 2026 18:05:39 +0000
Message-ID: <602418.patch.b6ce678e966a@nixpkgs.nixlore.dev>
In-Reply-To: <602418@nixpkgs.nixlore.dev>
References: <602418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602418/commits/b6ce678e966ac6fdec6874014dca0a31a6e66542
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../microsoft-kiota-serialization-text/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-text/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-text/default.nix
index be5b0530f8e1..60f79eed49bd 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-text/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-text/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "microsoft-kiota-serialization-text";
-  version = "1.19.0";
+  version = "1.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "kiota-python";
     tag = "microsoft-kiota-serialization-text-v${version}";
-    hash = "sha256-6+4QSiEkf5C5qdCQZeGpFXiiI/8r5vcymLsOq3AvQOo=";
+    hash = "sha256-q2+JjMZ8D7+L0WsU52I3H62bjGAd2lSnERm4nM9Fmxg=";
   };
 
   sourceRoot = "${src.name}/packages/serialization/text/";
