From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rstr: 4.0.0 -> 4.0.1
Date: Wed, 16 Dec 2026 17:58:12 +0000
Message-ID: <603310.patch.7e239cef477b@nixpkgs.nixlore.dev>
In-Reply-To: <603310@nixpkgs.nixlore.dev>
References: <603310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603310/commits/7e239cef477b1c02dddd48d3bca5017ed7bffc41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rstr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rstr/default.nix b/pkgs/development/python-modules/rstr/default.nix
index 8ad3ac449ff3..b79c4eae5422 100644
--- a/pkgs/development/python-modules/rstr/default.nix
+++ b/pkgs/development/python-modules/rstr/default.nix
@@ -9,11 +9,11 @@
 
 buildPythonPackage rec {
   pname = "rstr";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Gh5/MEsCke28EpVanLQJO/4cfB1I4Hl+dSuzvyokV0o=";
+    hash = "sha256-Sbp344jSl0dWzlaMYPcRGBEcEtlk7SnR8G+z/ePdgVk=";
   };
 
   pyproject = true;
