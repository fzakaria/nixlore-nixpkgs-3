From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydaikin: 2.24.1 -> 2.26.0
Date: Thu, 17 Dec 2026 08:04:41 +0000
Message-ID: <603565.patch.029da8e0d563@nixpkgs.nixlore.dev>
In-Reply-To: <603565@nixpkgs.nixlore.dev>
References: <603565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603565/commits/029da8e0d563ba7c8db8ab0a760a84db3cfd177c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fredrike/pydaikin/compare/v2.24.1...v2.26.0

Changelog: https://github.com/fredrike/pydaikin/releases/tag/v2.26.0
---
 pkgs/development/python-modules/pydaikin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydaikin/default.nix b/pkgs/development/python-modules/pydaikin/default.nix
index dbd2974a8c2b..d65d1bfd1ba8 100644
--- a/pkgs/development/python-modules/pydaikin/default.nix
+++ b/pkgs/development/python-modules/pydaikin/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydaikin";
-  version = "2.24.1";
+  version = "2.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fredrike";
     repo = "pydaikin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gYoXeQ6oFuZOt6yeHGi/azwjKKAowCmm2GxdA/RXHec=";
+    hash = "sha256-k9fWirbhcTRuX9ZsdeiRxOa1gaY9MaUqOirWYwt6uec=";
   };
 
   __darwinAllowLocalNetworking = true;
