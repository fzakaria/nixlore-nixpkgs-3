From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.multipart: 2.0.1 -> 2.0.2
Date: Thu, 24 Dec 2026 09:42:08 +0000
Message-ID: <606832.patch.6536d155ee4c@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/6536d155ee4c5313e9cf73ebbc979bd54912ed53
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094208.caOtJ4F3skIP1617cHhzSyN33QhBaSpRa3vCPuKgT1s@z>

Diff: https://github.com/defnull/multipart/compare/v2.0.1...v2.0.2

Changelog: https://github.com/defnull/multipart/releases/tag/v2.0.2
(cherry picked from commit 2c3c8aa383790bfc282a08ea2ce33675b2060e37)
---
 pkgs/development/python-modules/multipart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multipart/default.nix b/pkgs/development/python-modules/multipart/default.nix
index 691fbf5b4687..ac92e3030eff 100644
--- a/pkgs/development/python-modules/multipart/default.nix
+++ b/pkgs/development/python-modules/multipart/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "multipart";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "defnull";
     repo = "multipart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Klo2HaIBo3xrCzQT2BxVpRCdaaKqCT1vtITMPABE6s0=";
+    hash = "sha256-9aHAcuOTDdkK6cXg9uOhm3rvEi14hnain6F3crEv6JM=";
   };
 
   build-system = [ flit-core ];
