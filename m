From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.alarmdecoder: 1.13.14 -> 1.14.0
Date: Thu, 17 Dec 2026 08:25:16 +0000
Message-ID: <603571.patch.cd913cc57fd8@nixpkgs.nixlore.dev>
In-Reply-To: <603571@nixpkgs.nixlore.dev>
References: <603571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603571/commits/cd913cc57fd8248f7011bbae62f425809ace8139
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217082516.VSaBO3clgQE9n8Mx3aZ6t6cS0w40bLiRr242iMJLU6U@z>

Diff: https://github.com/nutechsoftware/alarmdecoder/compare/1.13.14...1.14.0

Changelog: https://github.com/nutechsoftware/alarmdecoder/releases/tag/1.14.0
---
 pkgs/development/python-modules/alarmdecoder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alarmdecoder/default.nix b/pkgs/development/python-modules/alarmdecoder/default.nix
index a0ed8c3d2baf..de4e7e993f33 100644
--- a/pkgs/development/python-modules/alarmdecoder/default.nix
+++ b/pkgs/development/python-modules/alarmdecoder/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "alarmdecoder";
-  version = "1.13.14";
+  version = "1.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nutechsoftware";
     repo = "alarmdecoder";
     rev = version;
-    hash = "sha256-qjn6OY8N1Miuou2aCHGhAQJtOEH1kE6XM8k1TPAibGU=";
+    hash = "sha256-b0F1l5DWUbelgWNYG7B67EHK1a5Q/K00GP0qIOKIf/4=";
   };
 
   postPatch = ''
