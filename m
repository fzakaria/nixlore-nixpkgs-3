From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-gammu: 3.5.1 -> 3.5.2
Date: Mon, 14 Dec 2026 14:35:03 +0000
Message-ID: <602344.patch.8a3a40977d3c@nixpkgs.nixlore.dev>
In-Reply-To: <602344@nixpkgs.nixlore.dev>
References: <602344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602344/commits/8a3a40977d3c7560140d1410619bcb3b9159d3a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-gammu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-gammu/default.nix b/pkgs/development/python-modules/python-gammu/default.nix
index c1c60c4fa4a8..602b3a122887 100644
--- a/pkgs/development/python-modules/python-gammu/default.nix
+++ b/pkgs/development/python-modules/python-gammu/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "python-gammu";
-  version = "3.5.1";
+  version = "3.5.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "gammu";
     repo = "python-gammu";
     rev = version;
-    hash = "sha256-hSc3fGI/on/DoiZiuYxxJoqdl6wmb+ZjXL6EjMmMlKU=";
+    hash = "sha256-iwmLTLab56EL7LGq+l76//w+K0xyFuVrhfwNSgg/ejk=";
   };
 
   nativeBuildInputs = [ pkg-config ];
