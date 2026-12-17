From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysma: 1.1.10 -> 1.1.16
Date: Thu, 17 Dec 2026 05:35:06 +0000
Message-ID: <603514.patch.24464e0c9634@nixpkgs.nixlore.dev>
In-Reply-To: <603514@nixpkgs.nixlore.dev>
References: <603514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603514/commits/24464e0c96347872d115d39d67d929075af332ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysma/default.nix b/pkgs/development/python-modules/pysma/default.nix
index 13a56bcaabde..a7ba1f2e2098 100644
--- a/pkgs/development/python-modules/pysma/default.nix
+++ b/pkgs/development/python-modules/pysma/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysma";
-  version = "1.1.10";
+  version = "1.1.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kellerza";
     repo = "pysma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O5XXnifpx4WXGGamSW63mJtVYLixfMeZyD38wpEMX8Q=";
+    hash = "sha256-EjSRJWzB+WkYRlSOu/1yDKeRsI4G7LsGPCUdcKb1Mq4=";
   };
 
   postPatch = ''
