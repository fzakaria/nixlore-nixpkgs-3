From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.btsocket: 0.3.0 -> 0.3.1
Date: Thu, 17 Dec 2026 08:35:02 +0000
Message-ID: <603579.patch.ad5b5c984b19@nixpkgs.nixlore.dev>
In-Reply-To: <603579@nixpkgs.nixlore.dev>
References: <603579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603579/commits/ad5b5c984b194d08a702db50b6d0f202292d0d62
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ukBaz/python-btsocket/compare/v0.3.0...v0.3.1
---
 pkgs/development/python-modules/btsocket/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/btsocket/default.nix b/pkgs/development/python-modules/btsocket/default.nix
index 79cf7c93baa5..acf67a6870aa 100644
--- a/pkgs/development/python-modules/btsocket/default.nix
+++ b/pkgs/development/python-modules/btsocket/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "btsocket";
-  version = "0.3.0";
+  version = "0.3.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ukBaz";
     repo = "python-btsocket";
     tag = "v${version}";
-    hash = "sha256-/T89GZJth7pBGQuN1ytCf649oWv7aZcfPHjYoftbLw8=";
+    hash = "sha256-3SZxpOOKuNoQBtDUXVjpnSugLuZLLtGVc8djH2ktjvI=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
