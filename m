From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.disposable-email-domains: 0.0.304 -> 0.0.308
Date: Sat, 02 Jan 2027 16:00:44 +0000
Message-ID: <610666.patch.c42b3c8de647@nixpkgs.nixlore.dev>
In-Reply-To: <610666@nixpkgs.nixlore.dev>
References: <610666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610666/commits/c42b3c8de64764f1c15eb3d0cbb51bad7e9a1e8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/disposable-email-domains/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/disposable-email-domains/default.nix b/pkgs/development/python-modules/disposable-email-domains/default.nix
index 421b465dcb2f..d103c0a37483 100644
--- a/pkgs/development/python-modules/disposable-email-domains/default.nix
+++ b/pkgs/development/python-modules/disposable-email-domains/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "disposable-email-domains";
-  version = "0.0.304";
+  version = "0.0.308";
   pyproject = true;
 
   # No tags on GitHub
   src = fetchPypi {
     pname = "disposable_email_domains";
     inherit (finalAttrs) version;
-    hash = "sha256-tp1eSzmg+5aM3DbdAzkUtrvuVxzbtr52AwZq75GS3dg=";
+    hash = "sha256-QssAAvJIH0v3uDtOnAL2kK0/3ur8k31LbFvarXC9HpI=";
   };
 
   build-system = [
