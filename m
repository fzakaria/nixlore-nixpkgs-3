From: "Vladimir Timofeenko" <id@vtimofeenko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioruckus: 0.49 -> 0.50
Date: Mon, 28 Dec 2026 19:12:51 +0000
Message-ID: <608619.patch.204e8b0947d9@nixpkgs.nixlore.dev>
In-Reply-To: <608619@nixpkgs.nixlore.dev>
References: <608619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608619/commits/204e8b0947d92429fd443abb7102a7f8de548501
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioruckus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioruckus/default.nix b/pkgs/development/python-modules/aioruckus/default.nix
index 6b2382425f95..2237aa5dc99c 100644
--- a/pkgs/development/python-modules/aioruckus/default.nix
+++ b/pkgs/development/python-modules/aioruckus/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioruckus";
-  version = "0.49";
+  version = "0.50";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ms264556";
     repo = "aioruckus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z3OmAwnm+3DUhsD7bD4fuMzy0+uN56xO9WYajteqtyw=";
+    hash = "sha256-KBF//M7GKAPOmMjVFFh5wvpimJ1v2JOs7t/MbrPr9gU=";
   };
 
   build-system = [
