From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lookyloo-models: 0.5.0 -> 0.5.1
Date: Mon, 14 Dec 2026 20:28:05 +0000
Message-ID: <602472.patch.82ba9020ab3b@nixpkgs.nixlore.dev>
In-Reply-To: <602472@nixpkgs.nixlore.dev>
References: <602472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602472/commits/82ba9020ab3b80c9a74ed69c83dcd84ff1dafb28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lookyloo/lookyloo-models/compare/v0.5.0...v0.5.1

Changelog: https://github.com/Lookyloo/lookyloo-models/releases/tag/vv0.5.1
---
 pkgs/development/python-modules/lookyloo-models/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lookyloo-models/default.nix b/pkgs/development/python-modules/lookyloo-models/default.nix
index c639ba238183..d3d733065bdb 100644
--- a/pkgs/development/python-modules/lookyloo-models/default.nix
+++ b/pkgs/development/python-modules/lookyloo-models/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lookyloo-models";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "lookyloo-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JQJxGlwBMJpIHRbk5snxY0Y0WkE5suv/p7H7Z0qqK2s=";
+    hash = "sha256-IIQSkLYTGxT5nIGHzN+O121UFmlQBIkEGnLnKWoAY/k=";
   };
 
   postPatch = ''
