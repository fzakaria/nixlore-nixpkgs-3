From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyhomee: 1.4.7 -> 1.4.9
Date: Wed, 23 Dec 2026 12:14:16 +0000
Message-ID: <606383.patch.5293966a313f@nixpkgs.nixlore.dev>
In-Reply-To: <606383@nixpkgs.nixlore.dev>
References: <606383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606383/commits/5293966a313f5585a60aa7dbd6e76ce01ee8d040
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhomee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhomee/default.nix b/pkgs/development/python-modules/pyhomee/default.nix
index 5c25c58a9e49..9cfa1ad546e3 100644
--- a/pkgs/development/python-modules/pyhomee/default.nix
+++ b/pkgs/development/python-modules/pyhomee/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyhomee";
-  version = "1.4.7";
+  version = "1.4.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Taraman17";
     repo = "pyHomee";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/qLs/ZmGc0N3Fs78Jbd0SbeMMf/gzMrXmrbeBFc7O6k=";
+    hash = "sha256-auzDqyzYFON89WKBBJ841YvfwiDaLJLzRd+u8Qqdiw4=";
   };
 
   build-system = [ setuptools ];
