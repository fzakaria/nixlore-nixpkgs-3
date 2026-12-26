From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiowebostv: 2.0.3 -> 2.1.0
Date: Sat, 26 Dec 2026 05:41:36 +0000
Message-ID: <607527.patch.90a38ec42c71@nixpkgs.nixlore.dev>
In-Reply-To: <607527@nixpkgs.nixlore.dev>
References: <607527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607527/commits/90a38ec42c7111af609a8d37a9bc2a99c80bfd4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiowebostv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
index 4aa747d0ee53..7ca9dac3f4e9 100644
--- a/pkgs/development/python-modules/aiowebostv/default.nix
+++ b/pkgs/development/python-modules/aiowebostv/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "aiowebostv";
-  version = "2.0.3";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiowebostv";
     tag = "v${version}";
-    hash = "sha256-dVWLijIOaJBP4AJvS/v2aUs8jVZO1tDJNUzn3nLKnzA=";
+    hash = "sha256-vYEhHgCEia1vDB9FEvN5ydyNkLCzoN6rvAQeO/fDu9M=";
   };
 
   postPatch = ''
