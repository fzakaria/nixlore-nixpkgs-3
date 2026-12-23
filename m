From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fireworks-ai: 1.2.44 -> 1.2.49
Date: Wed, 23 Dec 2026 06:57:15 +0000
Message-ID: <606297.patch.b50966a4e868@nixpkgs.nixlore.dev>
In-Reply-To: <606297@nixpkgs.nixlore.dev>
References: <606297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606297/commits/b50966a4e868fca514f22da08dbdbab35279ebfe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fireworks-ai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index 7d82c4d241fe..e36555768c0a 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fireworks-ai";
-  version = "1.2.44";
+  version = "1.2.49";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fw-ai-external";
     repo = "python-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4jsArtUnpzfWo9ksvOlOc6LIY+oUPvSIpshbsbTthyk=";
+    hash = "sha256-w0w2USswC+/htkg2w1mJX2nn+9Q/zh5Ki+gHRlezhdo=";
   };
 
   postPatch = ''
