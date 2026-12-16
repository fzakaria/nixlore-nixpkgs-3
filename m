From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ga4gh: 2.3.3 -> 2.4.0-a6
Date: Wed, 16 Dec 2026 22:42:24 +0000
Message-ID: <603437.patch.325b8439c68f@nixpkgs.nixlore.dev>
In-Reply-To: <603437@nixpkgs.nixlore.dev>
References: <603437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603437/commits/325b8439c68f78e1612f7c9a653fa454f24b78a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216224224.1rFNnLXvCR03xCr42FuIVzVdlglP6_5wpfmwRGA26Bs@z>

---
 pkgs/development/python-modules/ga4gh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ga4gh/default.nix b/pkgs/development/python-modules/ga4gh/default.nix
index 5e7eaba69130..59ff2a42c08b 100644
--- a/pkgs/development/python-modules/ga4gh/default.nix
+++ b/pkgs/development/python-modules/ga4gh/default.nix
@@ -20,13 +20,13 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "ga4gh.vrs";
-  version = "2.3.3";
+  version = "2.4.0-a6";
 
   src = fetchFromGitHub {
     owner = "ga4gh";
     repo = "vrs-python";
     tag = finalAttrs.version;
-    hash = "sha256-6ULUSnrJmIo6ne4cCNAgZDKcGSsffUhKXZ0/5RjbSAA=";
+    hash = "sha256-SIbbPWEgQGHMydoTAi04wsrBe59SjG/3kF75KE04nsw=";
   };
 
   pyproject = true;
