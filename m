From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bytestruct: 0.2.0 -> 0.3.0
Date: Tue, 15 Dec 2026 13:28:03 +0000
Message-ID: <602771.patch.24d5e4e52ce6@nixpkgs.nixlore.dev>
In-Reply-To: <602771@nixpkgs.nixlore.dev>
References: <602771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602771/commits/24d5e4e52ce6b5aaa4e9ab580c38fea55d2f1b4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bytestruct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bytestruct/default.nix b/pkgs/development/python-modules/bytestruct/default.nix
index dfbe0cffd411..f2b5377f3294 100644
--- a/pkgs/development/python-modules/bytestruct/default.nix
+++ b/pkgs/development/python-modules/bytestruct/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bytestruct";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doronz88";
     repo = "bytestruct";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Uc1RlBgVQ0PZYDHhm1QsWME/7qdFeixKUoDQUpV0H1k=";
+    hash = "sha256-RckLsNfYvRDns4hf99T/LHAk5EpCS2WzGkc04As1A0g=";
   };
 
   build-system = [
