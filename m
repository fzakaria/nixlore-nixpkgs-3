From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.moto: 5.2.3 -> 5.2.7
Date: Sat, 12 Dec 2026 15:19:46 +0000
Message-ID: <601400.patch.a4588eca2bbf@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/a4588eca2bbffebe2dca7c8822e47610477b7ace
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151946.MaQwAgOvVK_17SmnlwsaKA1Raucc4BNVVAwQpO9OBYg@z>

Diff: https://github.com/getmoto/moto/compare/5.2.3...5.2.7

Changelog: https://github.com/getmoto/moto/blob/5.2.7/CHANGELOG.md
---
 pkgs/development/python-modules/moto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index 4e4d5d372801..4dec80f6c816 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage rec {
   pname = "moto";
-  version = "5.2.3";
+  version = "5.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getmoto";
     repo = "moto";
     tag = version;
-    hash = "sha256-7wE44MYdRf9p3/ac2qOPpLaS0bkpoh84R+rdJp5oycU=";
+    hash = "sha256-52nWVGRa7S07MAB3yfV4PBMXOWl3WeS0UaSRvDwzvbE=";
   };
 
   build-system = [
