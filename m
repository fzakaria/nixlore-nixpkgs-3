From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-tts: 4.0.1 -> 4.0.2
Date: Mon, 28 Dec 2026 12:20:57 +0000
Message-ID: <608444.patch.587fe950b0c0@nixpkgs.nixlore.dev>
In-Reply-To: <608444@nixpkgs.nixlore.dev>
References: <608444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608444/commits/587fe950b0c0fb3efbc7344f1f8084c99d5b0003
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kyutai-labs/pocket-tts/compare/v4.0.1...v4.0.2

Changelog: https://github.com/kyutai-labs/pocket-tts/releases/tag/v4.0.2
---
 pkgs/development/python-modules/pocket-tts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pocket-tts/default.nix b/pkgs/development/python-modules/pocket-tts/default.nix
index e100e236de4c..c619d2b2ac4f 100644
--- a/pkgs/development/python-modules/pocket-tts/default.nix
+++ b/pkgs/development/python-modules/pocket-tts/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pocket-tts";
-  version = "4.0.1";
+  version = "4.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kyutai-labs";
     repo = "pocket-tts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wSYp4wcqMYkqpWjN/X7gePlPWf63VSAsAAF4LOckDTw=";
+    hash = "sha256-8he55gHBXiFl28lGULJV4mZxojJ7PMU/M6+hZEKXVv4=";
   };
 
   build-system = [
