From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.faraday-plugins: 1.32.0 -> 1.32.1
Date: Thu, 17 Dec 2026 08:38:37 +0000
Message-ID: <603585.patch.922b91a63f8c@nixpkgs.nixlore.dev>
In-Reply-To: <603585@nixpkgs.nixlore.dev>
References: <603585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603585/commits/922b91a63f8c8ff41557126a96bd215311852309
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/infobyte/faraday_plugins/compare/1.32.0...1.32.1

Changelog: https://github.com/infobyte/faraday_plugins/releases/tag/1.32.1
---
 pkgs/development/python-modules/faraday-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/faraday-plugins/default.nix b/pkgs/development/python-modules/faraday-plugins/default.nix
index 13fe9f171e1e..4911d0c19550 100644
--- a/pkgs/development/python-modules/faraday-plugins/default.nix
+++ b/pkgs/development/python-modules/faraday-plugins/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "faraday-plugins";
-  version = "1.32.0";
+  version = "1.32.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "infobyte";
     repo = "faraday_plugins";
     tag = finalAttrs.version;
-    hash = "sha256-UsAhIQA6ZQE7MW4vAOOkankOs7cFNzYvKjc+a9Dq1PA=";
+    hash = "sha256-LT3N1TWyhOG5LnmY2dYF4eNoMPKKJlpF7f6TdnxNvWg=";
   };
 
   postPatch = ''
