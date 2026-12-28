From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/63] python3Packages.aiohue: 4.9.3 -> 4.9.5
Date: Mon, 28 Dec 2026 20:14:45 +0000
Message-ID: <608646.patch.02f74747f27e@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/02f74747f27e65b2e7f7d66f83d2e711ee46b5c3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201445.i9xMuZt3NTj8q1xtKOODNYjc8uccSQuLL3O4DVa2Kyk@z>

Diff: https://github.com/home-assistant-libs/aiohue/compare/4.9.3...4.9.5

Changelog: https://github.com/home-assistant-libs/aiohue/releases/tag/4.9.5
---
 pkgs/development/python-modules/aiohue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohue/default.nix b/pkgs/development/python-modules/aiohue/default.nix
index b84aea1acf6c..468ccffd62e9 100644
--- a/pkgs/development/python-modules/aiohue/default.nix
+++ b/pkgs/development/python-modules/aiohue/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohue";
-  version = "4.9.3";
+  version = "4.9.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiohue";
     tag = finalAttrs.version;
-    hash = "sha256-sNWNs6tqNrVlojPt8YtMDYRMuh5td0D7Co1zEAKnLAQ=";
+    hash = "sha256-GFxSCJNdRJcazkTpS2GtyckDMyRtXNGAXF27IK5mpS0=";
   };
 
   postPatch = ''
