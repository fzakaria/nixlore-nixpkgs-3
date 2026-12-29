From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hijridate: 2.6.0 -> 2.7.0
Date: Tue, 29 Dec 2026 16:16:17 +0000
Message-ID: <608994.patch.6856845ee862@nixpkgs.nixlore.dev>
In-Reply-To: <608994@nixpkgs.nixlore.dev>
References: <608994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608994/commits/6856845ee8624c670932224a8a45b07acc1131b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hijridate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hijridate/default.nix b/pkgs/development/python-modules/hijridate/default.nix
index afa2ca565f0d..2510088f0578 100644
--- a/pkgs/development/python-modules/hijridate/default.nix
+++ b/pkgs/development/python-modules/hijridate/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "hijridate";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dralshehri";
     repo = "hijridate";
     tag = "v${version}";
-    hash = "sha256-xnFF81l1ZqtH91NzYvjzXpXpN/zeHdARJYx6L5VNBSo=";
+    hash = "sha256-EFNpRJWp+SM2XIztqg7c5Azq40hPLP1t7UwMbwizAjU=";
   };
 
   build-system = [
