From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.roma: 1.8.0 -> 1.8.1
Date: Wed, 23 Dec 2026 03:21:18 +0000
Message-ID: <606255.patch.58be8b8b2d3c@nixpkgs.nixlore.dev>
In-Reply-To: <606255@nixpkgs.nixlore.dev>
References: <606255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606255/commits/58be8b8b2d3c1327f852d2b446b7ec446d332191
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/roma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/roma/default.nix b/pkgs/development/python-modules/roma/default.nix
index af1177a5e471..80b8a09c4af5 100644
--- a/pkgs/development/python-modules/roma/default.nix
+++ b/pkgs/development/python-modules/roma/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "roma";
-  version = "1.8.0";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "naver";
     repo = "roma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y8pctpPCNy+Bl8dn9h37uRFL+Iz8yRk1D7wedmDErPc=";
+    hash = "sha256-hrekh6SR6cvVmeobdRpL2qS3H9vProF1aPTCpizdb0w=";
   };
 
   build-system = [
