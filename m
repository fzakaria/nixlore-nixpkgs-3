From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.logfire-sdk: 5.5.0 -> 5.6.0
Date: Mon, 09 Nov 2026 07:02:49 +0000
Message-ID: <585287.patch.a41d75998098@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/a41d7599809865ee59205bc3796c3c6365e53af0
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/logfire/compare/v5.5.0...v5.6.0

Changelog: https://logfire.pydantic.dev/docs/release-notes
---
 pkgs/development/python-modules/logfire-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/logfire-sdk/default.nix b/pkgs/development/python-modules/logfire-sdk/default.nix
index 44dbb85a04d7..1aedec94b74d 100644
--- a/pkgs/development/python-modules/logfire-sdk/default.nix
+++ b/pkgs/development/python-modules/logfire-sdk/default.nix
@@ -53,14 +53,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "logfire-sdk";
-  version = "5.5.0";
+  version = "5.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "logfire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CtYB3Xn89Pjt5G8sTtsybis8KSA/EKj1YyTFXjJniZI=";
+    hash = "sha256-41tNag9kLZDr8CKbc3o+SVBn1msydywRn3ljah8Unrk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/logfire-sdk";
