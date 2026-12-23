From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.43 -> 2.5.45
Date: Wed, 23 Dec 2026 23:47:57 +0000
Message-ID: <606706.patch.0b24db041379@nixpkgs.nixlore.dev>
In-Reply-To: <606706@nixpkgs.nixlore.dev>
References: <606706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606706/commits/0b24db04137950028d3e36e9dd5cca5c02e6360d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.5.43...2.5.45

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.45
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 5c1a83b1300a..089058318926 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.43";
+  version = "2.5.45";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-Ufx5VeLv5eE+NKLnMInFUMeY+rJP4l4crarz6iH1OiQ=";
+    hash = "sha256-7qahITwEdnXqV6CiGZ96uqRl8voefqFQ+nxZx9QWXNk=";
   };
 
   build-system = [
