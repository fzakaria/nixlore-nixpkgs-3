From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiowebostv: 2.0.1 -> 2.0.3
Date: Mon, 14 Dec 2026 10:42:17 +0000
Message-ID: <602270.patch.1ee5804d716c@nixpkgs.nixlore.dev>
In-Reply-To: <602270@nixpkgs.nixlore.dev>
References: <602270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602270/commits/1ee5804d716cd1c8f9fda61c8cb6abf2f8e78afe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214104217.6ERW_hy3SiSBTQC6njoUgV5q35zXy0XETIPHFOurjIk@z>

---
 pkgs/development/python-modules/aiowebostv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
index 37fe2f79210d..4aa747d0ee53 100644
--- a/pkgs/development/python-modules/aiowebostv/default.nix
+++ b/pkgs/development/python-modules/aiowebostv/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "aiowebostv";
-  version = "2.0.1";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiowebostv";
     tag = "v${version}";
-    hash = "sha256-Q4lGLFhfVvlALOh/BNVsLvQ9N0n97RsLp30pi7T55tE=";
+    hash = "sha256-dVWLijIOaJBP4AJvS/v2aUs8jVZO1tDJNUzn3nLKnzA=";
   };
 
   postPatch = ''
