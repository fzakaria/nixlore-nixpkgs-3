From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.microsoft-kiota-serialization-multipart: 1.19.0 -> 1.19.1
Date: Mon, 14 Dec 2026 18:01:17 +0000
Message-ID: <602415.patch.df3a47fb23cf@nixpkgs.nixlore.dev>
In-Reply-To: <602415@nixpkgs.nixlore.dev>
References: <602415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602415/commits/df3a47fb23cfece909e4ca2c1e7861a874647187
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../microsoft-kiota-serialization-multipart/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
index ab6ea8cf2927..2d776bea5e48 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "microsoft-kiota-serialization-multipart";
-  version = "1.19.0";
+  version = "1.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "kiota-python";
     tag = "microsoft-kiota-serialization-multipart-v${version}";
-    hash = "sha256-6+4QSiEkf5C5qdCQZeGpFXiiI/8r5vcymLsOq3AvQOo=";
+    hash = "sha256-q2+JjMZ8D7+L0WsU52I3H62bjGAd2lSnERm4nM9Fmxg=";
   };
 
   sourceRoot = "${src.name}/packages/serialization/multipart/";
