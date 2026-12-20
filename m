From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dasbus: fix version
Date: Sun, 20 Dec 2026 01:02:58 +0000
Message-ID: <604879.patch.a7f252485510@nixpkgs.nixlore.dev>
In-Reply-To: <604879@nixpkgs.nixlore.dev>
References: <604879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604879/commits/a7f252485510a582a87433373a49cab60f8d99aa
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dasbus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dasbus/default.nix b/pkgs/development/python-modules/dasbus/default.nix
index 271c8bb63de2..dbe69712e7b9 100644
--- a/pkgs/development/python-modules/dasbus/default.nix
+++ b/pkgs/development/python-modules/dasbus/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "dasbus";
-  version = "unstable-11-10-2022";
+  version = "1.7-2022-unstable-11-10";
   pyproject = true;
 
   src = fetchFromGitHub {
