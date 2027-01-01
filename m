From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.janome: 0.6.0 -> 0.6.1
Date: Fri, 01 Jan 2027 04:16:37 +0000
Message-ID: <610045.patch.1845c5efe2e9@nixpkgs.nixlore.dev>
In-Reply-To: <610045@nixpkgs.nixlore.dev>
References: <610045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610045/commits/1845c5efe2e97e2e1a76541aed3c6c6b8dca7200
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/janome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/janome/default.nix b/pkgs/development/python-modules/janome/default.nix
index 9f491cb8f635..503daba730ab 100644
--- a/pkgs/development/python-modules/janome/default.nix
+++ b/pkgs/development/python-modules/janome/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "janome";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mocobeta";
     repo = "janome";
     tag = finalAttrs.version;
-    hash = "sha256-DNYflFhlHEJy14xH4vKka0PUBJMyZ5nOJx8FOHb9G2c=";
+    hash = "sha256-c7+7OjNcMfhYjn9WAPPDKVL2BH/xV6EL2yXVWc/Sn5Q=";
   };
 
   build-system = [ hatchling ];
