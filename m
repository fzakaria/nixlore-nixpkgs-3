From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wassima: 2.1.5 -> 2.1.6
Date: Thu, 17 Dec 2026 05:51:21 +0000
Message-ID: <603516.patch.609bf44bb2e9@nixpkgs.nixlore.dev>
In-Reply-To: <603516@nixpkgs.nixlore.dev>
References: <603516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603516/commits/609bf44bb2e9695acfea8a2a57d7a8bbf93917e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wassima/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wassima/default.nix b/pkgs/development/python-modules/wassima/default.nix
index 0ca5db106c23..ecfe28bdfb3d 100644
--- a/pkgs/development/python-modules/wassima/default.nix
+++ b/pkgs/development/python-modules/wassima/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wassima";
-  version = "2.1.5";
+  version = "2.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "wassima";
     tag = finalAttrs.version;
-    hash = "sha256-2jVcBTwUvXUVT41uEcIoIajRbPQoCQoOMH/TV8uCm0k=";
+    hash = "sha256-6ivYl40YrQyr77cafq3FBEQdXbyde+B6fQi2aes3PIw=";
   };
 
   build-system = [ hatchling ];
