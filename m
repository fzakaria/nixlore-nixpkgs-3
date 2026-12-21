From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.disposable-email-domains: 0.0.296 -> 0.0.304
Date: Mon, 21 Dec 2026 04:03:56 +0000
Message-ID: <605332.patch.ae1f18515e3d@nixpkgs.nixlore.dev>
In-Reply-To: <605332@nixpkgs.nixlore.dev>
References: <605332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605332/commits/ae1f18515e3d2b36d5db0041cf2dc4c82ecb4975
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/disposable-email-domains/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/disposable-email-domains/default.nix b/pkgs/development/python-modules/disposable-email-domains/default.nix
index c75e9e25ebcb..421b465dcb2f 100644
--- a/pkgs/development/python-modules/disposable-email-domains/default.nix
+++ b/pkgs/development/python-modules/disposable-email-domains/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "disposable-email-domains";
-  version = "0.0.296";
+  version = "0.0.304";
   pyproject = true;
 
   # No tags on GitHub
   src = fetchPypi {
     pname = "disposable_email_domains";
     inherit (finalAttrs) version;
-    hash = "sha256-WIZVhHtOezX86DDy2485+8rrroz2MLjCW+yOSJMBVBQ=";
+    hash = "sha256-tp1eSzmg+5aM3DbdAzkUtrvuVxzbtr52AwZq75GS3dg=";
   };
 
   build-system = [
