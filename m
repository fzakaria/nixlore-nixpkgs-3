From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smartthings-local: 0.1.27 -> 0.1.30
Date: Sun, 27 Dec 2026 03:58:59 +0000
Message-ID: <607886.patch.9a15881ce42a@nixpkgs.nixlore.dev>
In-Reply-To: <607886@nixpkgs.nixlore.dev>
References: <607886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607886/commits/9a15881ce42a81c276f947e6e6e3ada24d8e1784
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smartthings-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smartthings-local/default.nix b/pkgs/development/python-modules/smartthings-local/default.nix
index f3d15de89c69..b314fd8ba6c8 100644
--- a/pkgs/development/python-modules/smartthings-local/default.nix
+++ b/pkgs/development/python-modules/smartthings-local/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "smartthings-local";
-  version = "0.1.27";
+  version = "0.1.30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "QuiteYellow";
     repo = "SmartThings-Local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QeuRcPWSyWuDlj6NYHYjsGw7CD9vn2BZUmJ01JvxKyY=";
+    hash = "sha256-jhyZgjrje0mJHt0dAH7Rw+a1tT9XFHI9Dmi/kUAExMw=";
   };
 
   build-system = [
