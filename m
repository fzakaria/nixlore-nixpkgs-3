From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tagoio-sdk: 5.1.10 -> 5.1.11
Date: Thu, 17 Dec 2026 07:30:07 +0000
Message-ID: <603539.patch.b716c9c9e031@nixpkgs.nixlore.dev>
In-Reply-To: <603539@nixpkgs.nixlore.dev>
References: <603539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603539/commits/b716c9c9e0312fbca20813cf9d9acfad3930dce1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tago-io/sdk-python/compare/v5.1.10...v5.1.11

Changelog: https://github.com/tago-io/sdk-python/releases/tag/v5.1.11
---
 pkgs/development/python-modules/tagoio-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tagoio-sdk/default.nix b/pkgs/development/python-modules/tagoio-sdk/default.nix
index 05d2405f8793..f8edfbfe5603 100644
--- a/pkgs/development/python-modules/tagoio-sdk/default.nix
+++ b/pkgs/development/python-modules/tagoio-sdk/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tagoio-sdk";
-  version = "5.1.10";
+  version = "5.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tago-io";
     repo = "sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/80QTLi4emHL/t+kkPVJ0fuMxrTBMl+tdctNeuC7PYw=";
+    hash = "sha256-1B/ZYc5FYU7+8gJtL/BKMatgoIQjqHbR3KPjMeSrs3U=";
   };
 
   pythonRelaxDeps = [ "requests" ];
