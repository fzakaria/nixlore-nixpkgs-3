From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.45 -> 2.5.46
Date: Wed, 30 Dec 2026 09:36:33 +0000
Message-ID: <609360.patch.03f25aa25811@nixpkgs.nixlore.dev>
In-Reply-To: <609360@nixpkgs.nixlore.dev>
References: <609360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609360/commits/03f25aa2581144bc9a0453774703507561efcf8a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.5.45...2.5.46

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.46
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 08dc8cf2f900..e93a284f8a93 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.45";
+  version = "2.5.46";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-7qahITwEdnXqV6CiGZ96uqRl8voefqFQ+nxZx9QWXNk=";
+    hash = "sha256-feusKOZW8MDdIqYJLRPMHJkrqHOTjHs1RJAgYtrxT1o=";
   };
 
   build-system = [
