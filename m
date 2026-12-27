From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytelegrambotapi: 4.38.0 -> 4.38.1
Date: Sun, 27 Dec 2026 20:24:31 +0000
Message-ID: <608205.patch.dc88149156b3@nixpkgs.nixlore.dev>
In-Reply-To: <608205@nixpkgs.nixlore.dev>
References: <608205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608205/commits/dc88149156b3132e755ae4b1e7607071becd7956
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyTelegramBotAPI/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
index fe4a01d6a55a..b89ea396b7d9 100644
--- a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
+++ b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytelegrambotapi";
-  version = "4.38.0";
+  version = "4.38.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eternnoir";
     repo = "pyTelegramBotAPI";
     tag = finalAttrs.version;
-    hash = "sha256-t1Vq4YQsM/vDxv8yTJRZr/SaoPagNKQWPaNrGqEonaE=";
+    hash = "sha256-saBViVRACq/PAIZR3qaXaUVb4m6/h7ew8r1oJLIwKuo=";
   };
 
   build-system = [ hatchling ];
