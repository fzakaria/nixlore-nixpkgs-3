From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quodlibet: 4.7.1 -> 4.8.0
Date: Sat, 02 Jan 2027 11:22:06 +0000
Message-ID: <610517.patch.e11cc9757668@nixpkgs.nixlore.dev>
In-Reply-To: <610517@nixpkgs.nixlore.dev>
References: <610517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610517/commits/e11cc9757668a7562e16249d95aa8a0f5fc6f73b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/quodlibet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 6169917a7d09..0d044a4f63ec 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -47,7 +47,7 @@
 }:
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "quodlibet${tag}";
-  version = "4.7.1";
+  version = "4.8.0";
   pyproject = true;
 
   outputs = [
@@ -59,7 +59,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "quodlibet";
     repo = "quodlibet";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-xr3c1e4tjw2YHuKbvNeUPBIFdHEcpztqXjHVDSSxYlo=";
+    hash = "sha256-TdF7oc4+S7jL71WGpJNOTjk16ofu7xI10eIAj+Zw7k0=";
   };
 
   # Fix "E   ModuleNotFoundError: No module named 'distutils'" in Python 3.12 or newer
