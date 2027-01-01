From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gliner: 0.2.30 -> 0.2.31
Date: Fri, 01 Jan 2027 11:10:23 +0000
Message-ID: <610109.patch.a3a304c33666@nixpkgs.nixlore.dev>
In-Reply-To: <610109@nixpkgs.nixlore.dev>
References: <610109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610109/commits/a3a304c336668f8036cb2b76b43f5a4a1e1a5f35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101111023.5JkPpNPyIWE-KlJINeWKY1HJitMy6PYerF6UiQEKp34@z>

---
 pkgs/development/python-modules/gliner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gliner/default.nix b/pkgs/development/python-modules/gliner/default.nix
index 8bb158e82408..dad5fcd9ee2a 100644
--- a/pkgs/development/python-modules/gliner/default.nix
+++ b/pkgs/development/python-modules/gliner/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gliner";
-  version = "0.2.30";
+  version = "0.2.31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "urchade";
     repo = "GLiNER";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x/1FNJ9r+NhGoR5+CPgQuSCO0W1TkkyZXI+Uj/Jf5Co=";
+    hash = "sha256-dFALgvJiHHp2rOWretlu+aWb3QTKmMFkHt2qCXbc8EY=";
   };
 
   build-system = [
