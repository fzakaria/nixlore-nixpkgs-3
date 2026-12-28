From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slack-sdk: 3.52.0 -> 3.53.0
Date: Mon, 28 Dec 2026 04:24:46 +0000
Message-ID: <608346.patch.3b4c55ba8c0e@nixpkgs.nixlore.dev>
In-Reply-To: <608346@nixpkgs.nixlore.dev>
References: <608346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608346/commits/3b4c55ba8c0ec2e004843d72b5fb4e41ae107f8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slack-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 997a9f340495..46ec8c3d82a5 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "slack-sdk";
-  version = "3.52.0";
+  version = "3.53.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "python-slack-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bt79ox5w7YzyKa554xYyMRbmjbEjjZQtQzWgBGAiL0s=";
+    hash = "sha256-H+8LbPaFchugUWIlEsngfQgx957DY+t8EYHl0nzXW6Y=";
   };
 
   build-system = [ setuptools ];
