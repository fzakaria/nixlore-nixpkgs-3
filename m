From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] proton-vpn-cli: 1.1.2 -> 1.2.0
Date: Sun, 20 Dec 2026 08:25:51 +0000
Message-ID: <604978.patch.da96a4c813ec@nixpkgs.nixlore.dev>
In-Reply-To: <604978@nixpkgs.nixlore.dev>
References: <604978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604978/commits/da96a4c813ec73973a0c128520ce4307c41b10d0
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-vpn-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn-cli/package.nix b/pkgs/by-name/pr/proton-vpn-cli/package.nix
index e3b21c5fcbad..3ab2bee1592d 100644
--- a/pkgs/by-name/pr/proton-vpn-cli/package.nix
+++ b/pkgs/by-name/pr/proton-vpn-cli/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "proton-vpn-cli";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sfISii4UJPx639rJBOkiX4sv+NQmY0zqw1om2tfOb6A=";
+    hash = "sha256-WQPkApfN/ydVBg/RSmwQLBjemJnARSFgFHufcXR6LYI=";
   };
 
   nativeBuildInputs = [
