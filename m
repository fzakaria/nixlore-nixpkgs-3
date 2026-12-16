From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slack-sdk: 3.49.0 -> 3.51.0
Date: Wed, 16 Dec 2026 05:33:41 +0000
Message-ID: <603064.patch.225790a0bdc9@nixpkgs.nixlore.dev>
In-Reply-To: <603064@nixpkgs.nixlore.dev>
References: <603064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603064/commits/225790a0bdc9574e38513b0cb2258d0e41cee16d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slack-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 37131f3f4a4d..e7a027ddeb70 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "slack-sdk";
-  version = "3.49.0";
+  version = "3.51.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "python-slack-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PxWDxC1Ny/PlIl3u50qO1hFDTKuTH6hPNaza+OhESoM=";
+    hash = "sha256-OXSeO+zQV8zm426bh6Ujd2dSGvuLSZM8QE09NJQuUzU=";
   };
 
   build-system = [ setuptools ];
