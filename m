From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioapcaccess: 1.0.0 -> 1.1.1
Date: Thu, 17 Dec 2026 08:25:27 +0000
Message-ID: <603572.patch.b02fe7574fa8@nixpkgs.nixlore.dev>
In-Reply-To: <603572@nixpkgs.nixlore.dev>
References: <603572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603572/commits/b02fe7574fa85c033d64d85fdbfb16c43c16bdf4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217082527.2sRqg3gky9rtrRRTh83Phi3x64DjuI3ncQdLwFEFKBg@z>

Diff: https://github.com/yuxincs/aioapcaccess/compare/v1.0.0...v1.1.1

Changelog: https://github.com/yuxincs/aioapcaccess/releases/tag/v1.1.1
---
 pkgs/development/python-modules/aioapcaccess/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioapcaccess/default.nix b/pkgs/development/python-modules/aioapcaccess/default.nix
index 6399fec6b31a..a99ea69f7ed2 100644
--- a/pkgs/development/python-modules/aioapcaccess/default.nix
+++ b/pkgs/development/python-modules/aioapcaccess/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "aioapcaccess";
-  version = "1.0.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yuxincs";
     repo = "aioapcaccess";
     tag = "v${version}";
-    hash = "sha256-gCi0vo4w3jr4w5neQS9v821rdfE+SqnUkrOrEQUET7E=";
+    hash = "sha256-RsoqRwKwekptal9BSYbwBoNTeDrqANNRBYiqRgu+HUs=";
   };
 
   build-system = [
