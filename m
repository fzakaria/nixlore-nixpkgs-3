From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.music-assistant-models: 1.1.242 -> 1.1.264
Date: Wed, 23 Dec 2026 16:08:16 +0000
Message-ID: <606534.patch.b4e6f7e88fef@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/b4e6f7e88fef4bf16a8eae87a7bb487d8c48ddfb
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/music-assistant-models/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/music-assistant-models/default.nix b/pkgs/development/python-modules/music-assistant-models/default.nix
index 6e9dbedb5ed0..8aebe64940d2 100644
--- a/pkgs/development/python-modules/music-assistant-models/default.nix
+++ b/pkgs/development/python-modules/music-assistant-models/default.nix
@@ -25,14 +25,14 @@ buildPythonPackage (finalAttrs: {
   pname = "music-assistant-models";
   # Must be compatible with music-assistant-client package
   # nixpkgs-update: no auto update
-  version = "1.1.242";
+  version = "1.1.264";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "models";
     tag = finalAttrs.version;
-    hash = "sha256-1oA/+cmMXksSMLd9vgbVmqeHZ1TXny0iY59FcLEEB/0=";
+    hash = "sha256-OGspbX9G2vHeJ7++XlTQRk3fIvl676ixlp55e07w+L8=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
