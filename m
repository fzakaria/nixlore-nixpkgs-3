From: "Nana Abeka Otoo" <82911284+naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.prosemble: 2.3.0 -> 2.4.0
Date: Sat, 16 May 2026 12:53:20 +0000
Message-ID: <520903.patch.ded83b9b9980@nixpkgs.nixlore.dev>
In-Reply-To: <520903@nixpkgs.nixlore.dev>
References: <520903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520903/commits/ded83b9b99809c207974555e5dbff609f66a3da2
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260516125320.QYj53MFTBmujEO_-NMDuqVW_is57vAigBIV7k6Pbzz0@z>

---
 pkgs/development/python-modules/prosemble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prosemble/default.nix b/pkgs/development/python-modules/prosemble/default.nix
index 6763810e2246..d17f3502516c 100644
--- a/pkgs/development/python-modules/prosemble/default.nix
+++ b/pkgs/development/python-modules/prosemble/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prosemble";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "naotoo1";
     repo = "prosemble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0wqYj3jhYWr/GPM3KCwYBT5sLYxzvopDfpMXmxy2kKM=";
+    hash = "sha256-mZ5I4OWatAbE0/fVUefT47NsRnBgonvPUF5oyeV2Dfg=";
   };
 
   build-system = [
