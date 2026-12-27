From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-lzo: 1.16 -> 1.17
Date: Sun, 27 Dec 2026 08:12:01 +0000
Message-ID: <607950.patch.ec5a748d6684@nixpkgs.nixlore.dev>
In-Reply-To: <607950@nixpkgs.nixlore.dev>
References: <607950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607950/commits/ec5a748d668455a710bec6b5e52ffb41619ec194
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-lzo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-lzo/default.nix b/pkgs/development/python-modules/python-lzo/default.nix
index 801d26f263b9..21b5aae9bc32 100644
--- a/pkgs/development/python-modules/python-lzo/default.nix
+++ b/pkgs/development/python-modules/python-lzo/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-lzo";
-  version = "1.16";
+  version = "1.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jd-boyd";
     repo = "python-lzo";
     tag = "v${version}";
-    hash = "sha256-iXAvOCzHPvNERMkE5y4QTHi4ZieW1wrYWYScs7zyb2c=";
+    hash = "sha256-L/wWUeHtXA6yQ5K7IlzHHeORHrIXXEgMrtU1WUI0qvk=";
   };
 
   nativeBuildInputs = [
