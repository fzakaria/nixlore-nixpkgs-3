From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sos: 4.12.1 -> 4.12.2
Date: Tue, 22 Dec 2026 06:13:29 +0000
Message-ID: <605869.patch.f0cfbf134362@nixpkgs.nixlore.dev>
In-Reply-To: <605869@nixpkgs.nixlore.dev>
References: <605869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605869/commits/f0cfbf134362e97067b8856c1b3b2e537d359709
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sos/package.nix b/pkgs/by-name/so/sos/package.nix
index 2a67358c07ea..6940ea434a7c 100644
--- a/pkgs/by-name/so/sos/package.nix
+++ b/pkgs/by-name/so/sos/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "sos";
-  version = "4.12.1";
+  version = "4.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sosreport";
     repo = "sos";
     tag = version;
-    hash = "sha256-wLBi+DL2Uy+CY/4M/4lBlNYp9PI71f63xcClyRobtcs=";
+    hash = "sha256-QQ0r8d3yVGlbZryEOrgpcXd2pRpgCLAk/iwR2Qe8MDc=";
   };
 
   build-system = [ python3Packages.setuptools ];
