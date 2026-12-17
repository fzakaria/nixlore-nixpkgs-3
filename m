From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykdebugparser: 1.10.0 -> 1.10.2
Date: Thu, 17 Dec 2026 06:30:46 +0000
Message-ID: <603526.patch.fb3e9b91f121@nixpkgs.nixlore.dev>
In-Reply-To: <603526@nixpkgs.nixlore.dev>
References: <603526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603526/commits/fb3e9b91f121cc8649aa966f9c9b3165e432a0db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykdebugparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykdebugparser/default.nix b/pkgs/development/python-modules/pykdebugparser/default.nix
index 3203936ec1e0..e6f46121a24b 100644
--- a/pkgs/development/python-modules/pykdebugparser/default.nix
+++ b/pkgs/development/python-modules/pykdebugparser/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pykdebugparser";
-  version = "1.10.0";
+  version = "1.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matan1008";
     repo = "pykdebugparser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yu0QOZVwRnY/aA4Q6eWqgr1y3QuIRuUEfjXLC7jIKPk=";
+    hash = "sha256-oFpnZ5UbGYwLWJHWRxNDrF0aLCKhQZ6RoGlDj3WEIxg=";
   };
 
   build-system = [
