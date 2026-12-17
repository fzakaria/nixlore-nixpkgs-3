From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keyrings-cryptfile: 1.4.1 -> 1.4.2
Date: Thu, 17 Dec 2026 22:13:36 +0000
Message-ID: <603967.patch.b3d47e534998@nixpkgs.nixlore.dev>
In-Reply-To: <603967@nixpkgs.nixlore.dev>
References: <603967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603967/commits/b3d47e534998d4a7ced21996019e1c934ab69af4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/keyrings-cryptfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keyrings-cryptfile/default.nix b/pkgs/development/python-modules/keyrings-cryptfile/default.nix
index 10b6919408af..7c6d251c702c 100644
--- a/pkgs/development/python-modules/keyrings-cryptfile/default.nix
+++ b/pkgs/development/python-modules/keyrings-cryptfile/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "keyrings-cryptfile";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frispete";
     repo = "keyrings.cryptfile";
     tag = "v${version}";
-    hash = "sha256-cDXx0s3o8hNqgzX4oNkjGhNcaUX5vi1uN2d9sdbiZwk=";
+    hash = "sha256-JFUDHp9/Dyig6JXy9awYSWC2o5oPAkuos6dD/GjawSo=";
   };
 
   build-system = [ setuptools ];
