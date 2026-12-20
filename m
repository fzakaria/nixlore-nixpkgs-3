From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dasbus: fix version
Date: Sun, 20 Dec 2026 01:02:58 +0000
Message-ID: <604879.patch.a67914985152@nixpkgs.nixlore.dev>
In-Reply-To: <604879@nixpkgs.nixlore.dev>
References: <604879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604879/commits/a67914985152979e24105a23204f6e0dd4e95a46
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dasbus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dasbus/default.nix b/pkgs/development/python-modules/dasbus/default.nix
index 271c8bb63de2..76691932426c 100644
--- a/pkgs/development/python-modules/dasbus/default.nix
+++ b/pkgs/development/python-modules/dasbus/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "dasbus";
-  version = "unstable-11-10-2022";
+  version = "1.7-unstable-2022-11-10";
   pyproject = true;
 
   src = fetchFromGitHub {
