From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.40 -> 2.5.41
Date: Tue, 15 Dec 2026 12:01:46 +0000
Message-ID: <602741.patch.e7ea8bc460d6@nixpkgs.nixlore.dev>
In-Reply-To: <602741@nixpkgs.nixlore.dev>
References: <602741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602741/commits/e7ea8bc460d657c0d704adcd39519e8ee29b1c39
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.5.40...2.5.41

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.41
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 164b3c32b488..3276d8b6095b 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.40";
+  version = "2.5.41";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-MjaYIdWleu6YXf23FTPk5WHzZ0E6DxvyHck7GQ0bC1s=";
+    hash = "sha256-T1M5VGEe2+AwZ6be4FCTs7WdUp0SSDvO8XETSj2a/NU=";
   };
 
   build-system = [
