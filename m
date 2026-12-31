From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioacaia: 0.2.3 -> 0.2.7
Date: Thu, 31 Dec 2026 09:09:59 +0000
Message-ID: <609752.patch.6db0610fb4e0@nixpkgs.nixlore.dev>
In-Reply-To: <609752@nixpkgs.nixlore.dev>
References: <609752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609752/commits/6db0610fb4e09d80f507b38934781748507df9d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioacaia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioacaia/default.nix b/pkgs/development/python-modules/aioacaia/default.nix
index c6e670200123..19a08668e826 100644
--- a/pkgs/development/python-modules/aioacaia/default.nix
+++ b/pkgs/development/python-modules/aioacaia/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "aioacaia";
-  version = "0.2.3";
+  version = "0.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "aioacaia";
     tag = "v${version}";
-    hash = "sha256-asD/ZmlKVn0wwElpNS8EsfHDR80waf8+2FaIxf2WWbI=";
+    hash = "sha256-eZ3TSGCM883z0hZ748NmiN+VToGaFyW5qSPYRUE1gdc=";
   };
 
   build-system = [ setuptools ];
