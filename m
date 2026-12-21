From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.togrill-bluetooth: 0.10.0 -> 0.13.0
Date: Mon, 21 Dec 2026 19:43:09 +0000
Message-ID: <605670.patch.bfc1ca69bdc4@nixpkgs.nixlore.dev>
In-Reply-To: <605670@nixpkgs.nixlore.dev>
References: <605670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605670/commits/bfc1ca69bdc4eb335c05be54fa666967cdea0623
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/togrill-bluetooth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/togrill-bluetooth/default.nix b/pkgs/development/python-modules/togrill-bluetooth/default.nix
index 71b0179d65b4..8eecba91f54d 100644
--- a/pkgs/development/python-modules/togrill-bluetooth/default.nix
+++ b/pkgs/development/python-modules/togrill-bluetooth/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "togrill-bluetooth";
-  version = "0.10.0";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "togrill-bluetooth";
     tag = version;
-    hash = "sha256-WWcGD0rWjNf8DLJZleyFaHD79pkqiHBxlCDPHp/DzgE=";
+    hash = "sha256-Bu4//GXycQlPTCTIftTJjAskOa38dKh+gQghyOrz1Hg=";
   };
 
   build-system = [
