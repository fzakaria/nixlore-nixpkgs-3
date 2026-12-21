From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.proton-vpn-daemon: 0.14.1 -> 0.14.4
Date: Mon, 21 Dec 2026 21:34:48 +0000
Message-ID: <605724.patch.e8f808dd73f7@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/e8f808dd73f70c238500a2c3ac6ff6d75c762529
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proton-vpn-daemon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-daemon/default.nix b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
index 8dde0a282766..fd3427a21220 100644
--- a/pkgs/development/python-modules/proton-vpn-daemon/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "proton-vpn-daemon";
-  version = "0.14.1";
+  version = "0.14.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-daemon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bgZgBilVRMiPPnh2EZSt8j6Jtjz2M5VdtFQVM4+5yf0=";
+    hash = "sha256-7hMI8pPItBYlxa8jJT5Fg7Qj0sgF1PVbdaqAoaLTHxw=";
   };
 
   build-system = [
