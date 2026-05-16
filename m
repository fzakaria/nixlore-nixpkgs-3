From: "Nana Abeka Otoo" <82911284+naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.prosemble: 2.1.0 -> 2.3.0
Date: Sat, 16 May 2026 12:53:19 +0000
Message-ID: <520903.patch.248c325aca80@nixpkgs.nixlore.dev>
In-Reply-To: <520903@nixpkgs.nixlore.dev>
References: <520903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520903/commits/248c325aca800c7ae31dab7fbc7a83e9f3cd1c7f
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260516125319._6Dqj6yX8ZWutZw2unGsgcPfv6JH_mJozritWnximg8@z>

---
 pkgs/development/python-modules/prosemble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prosemble/default.nix b/pkgs/development/python-modules/prosemble/default.nix
index 8751f154cb96..6763810e2246 100644
--- a/pkgs/development/python-modules/prosemble/default.nix
+++ b/pkgs/development/python-modules/prosemble/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prosemble";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "naotoo1";
     repo = "prosemble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-296Z1lHBcOVQbkfO7KlNnWe7f7xjbKFHJRfGUPaHKWY=";
+    hash = "sha256-0wqYj3jhYWr/GPM3KCwYBT5sLYxzvopDfpMXmxy2kKM=";
   };
 
   build-system = [
