From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyreadstat: 1.3.5 -> 1.3.9
Date: Sun, 16 Aug 2026 22:52:21 +0000
Message-ID: <553462.patch.f762213d12c9@nixpkgs.nixlore.dev>
In-Reply-To: <553462@nixpkgs.nixlore.dev>
References: <553462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553462/commits/f762213d12c9fecefb45c364cfc0dca3adb503a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyreadstat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyreadstat/default.nix b/pkgs/development/python-modules/pyreadstat/default.nix
index 22e620d13eae..534dab2a3b8d 100644
--- a/pkgs/development/python-modules/pyreadstat/default.nix
+++ b/pkgs/development/python-modules/pyreadstat/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pyreadstat";
-  version = "1.3.5";
+  version = "1.3.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Roche";
     repo = "pyreadstat";
     tag = "v${version}";
-    hash = "sha256-9SSY8wX0CMEjoSOHZHH9z5e5/PU4EsXiRxu8f2EXzZk=";
+    hash = "sha256-R3ESJu005gY0kj/UvWSpHzWXbEp80/0lAlYgOl61Tg4=";
   };
 
   build-system = [
