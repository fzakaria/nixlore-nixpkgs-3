From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slack-bolt: 1.31.1 -> 1.31.2
Date: Sun, 20 Dec 2026 18:32:30 +0000
Message-ID: <605156.patch.26819f8d3e75@nixpkgs.nixlore.dev>
In-Reply-To: <605156@nixpkgs.nixlore.dev>
References: <605156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605156/commits/26819f8d3e75bdb7c4cb2fe9b81143774e3889bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slack-bolt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slack-bolt/default.nix b/pkgs/development/python-modules/slack-bolt/default.nix
index 398491834a1a..f3aa6a286f1a 100644
--- a/pkgs/development/python-modules/slack-bolt/default.nix
+++ b/pkgs/development/python-modules/slack-bolt/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "slack-bolt";
-  version = "1.31.1";
+  version = "1.31.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "bolt-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+P3SlsQmH9O7q7GEPUtJcKMJFWfrWJ0LQZTkcbEwgE8=";
+    hash = "sha256-qEDfpMWsuXTBGkQT7zix9gbetjkXsNdiK6Uf+feD7Ts=";
   };
 
   build-system = [ setuptools ];
