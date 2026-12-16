From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagios: 4.5.14 -> 4.5.15
Date: Wed, 16 Dec 2026 03:44:50 +0000
Message-ID: <603043.patch.992297180c97@nixpkgs.nixlore.dev>
In-Reply-To: <603043@nixpkgs.nixlore.dev>
References: <603043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603043/commits/992297180c9702cabaf847a0ba77b776b2484187
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nagios/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nagios/package.nix b/pkgs/by-name/na/nagios/package.nix
index 8e218af691bf..aa920c557fc1 100644
--- a/pkgs/by-name/na/nagios/package.nix
+++ b/pkgs/by-name/na/nagios/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nagios";
-  version = "4.5.14";
+  version = "4.5.15";
 
   src = fetchFromGitHub {
     owner = "NagiosEnterprises";
     repo = "nagioscore";
     tag = "nagios-${finalAttrs.version}";
-    hash = "sha256-hU+Q/GiT99WXL2r+7KRhypAp/Rvo2/ydEVtX6GlY7vU=";
+    hash = "sha256-+qbLb539fbeBnTsEXtKtnEkPMd/trq+WO/JaaFxu/qA=";
   };
 
   patches = [ ./nagios.patch ];
