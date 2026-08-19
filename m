From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitstruct: 8.22.1 -> 8.24.2
Date: Wed, 19 Aug 2026 16:10:14 +0000
Message-ID: <554354.patch.79c8bae29fe1@nixpkgs.nixlore.dev>
In-Reply-To: <554354@nixpkgs.nixlore.dev>
References: <554354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554354/commits/79c8bae29fe113d9b2201f71c73bbd7054507703
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitstruct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitstruct/default.nix b/pkgs/development/python-modules/bitstruct/default.nix
index 2954b0a77a19..147d0324950a 100644
--- a/pkgs/development/python-modules/bitstruct/default.nix
+++ b/pkgs/development/python-modules/bitstruct/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "bitstruct";
-  version = "8.22.1";
+  version = "8.24.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eerimoq";
     repo = "bitstruct";
     tag = version;
-    hash = "sha256-Egiac+1x3HaaGV6ThjChfjKbT0WvQDb1EMuyOxLY7Kg=";
+    hash = "sha256-hyt38lLWyJPJOOZdztykP45Tf0BPwxD45igovpIvKFg=";
   };
 
   build-system = [
