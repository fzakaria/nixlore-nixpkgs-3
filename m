From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytelegrambotapi: 4.37.0 -> 4.38.0
Date: Tue, 15 Dec 2026 20:40:23 +0000
Message-ID: <602946.patch.119f0140e2f3@nixpkgs.nixlore.dev>
In-Reply-To: <602946@nixpkgs.nixlore.dev>
References: <602946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602946/commits/119f0140e2f338617195610c4434704d8ea664ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyTelegramBotAPI/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
index 7c64168bf205..fe4a01d6a55a 100644
--- a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
+++ b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytelegrambotapi";
-  version = "4.37.0";
+  version = "4.38.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eternnoir";
     repo = "pyTelegramBotAPI";
     tag = finalAttrs.version;
-    hash = "sha256-RVrCL/fwPiKUylMxush5TkRk2qb7mMPmKCrLq1z7nJg=";
+    hash = "sha256-t1Vq4YQsM/vDxv8yTJRZr/SaoPagNKQWPaNrGqEonaE=";
   };
 
   build-system = [ hatchling ];
