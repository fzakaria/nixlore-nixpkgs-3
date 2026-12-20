From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.doclang: 0.8.1 -> 0.11.0
Date: Sun, 20 Dec 2026 18:31:32 +0000
Message-ID: <605155.patch.316ef04724a3@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155/commits/316ef04724a3b72eddc47aab0d470c42749a4db3
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doclang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/doclang/default.nix b/pkgs/development/python-modules/doclang/default.nix
index 7d19feed6ccf..adcf6387c669 100644
--- a/pkgs/development/python-modules/doclang/default.nix
+++ b/pkgs/development/python-modules/doclang/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "doclang";
-  version = "0.8.1";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doclang-project";
     repo = "doclang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c/T1igyUVPoK5WC5NjQEHP8fLsNO473bgaAcUjrRiFw=";
+    hash = "sha256-7kmQA8oEXxXqvhKjfTkOO8ADv3DAnNBwMwCJc6rNv7s=";
   };
 
   build-system = [
