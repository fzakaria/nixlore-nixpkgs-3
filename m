From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.attn-gym: 0.0.21 -> 0.0.22
Date: Tue, 29 Dec 2026 21:25:35 +0000
Message-ID: <609128.patch.7159da5a13ef@nixpkgs.nixlore.dev>
In-Reply-To: <609128@nixpkgs.nixlore.dev>
References: <609128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609128/commits/7159da5a13ef7869cb80b74455c5d9b72eb2d2e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229212535.ag8eNQXdbRzLuhieQ6IZpoDOGLkfiO1hLJZP0f3VJqo@z>

---
 pkgs/development/python-modules/attn-gym/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/attn-gym/default.nix b/pkgs/development/python-modules/attn-gym/default.nix
index 78fbfa20bf58..13e626fab27e 100644
--- a/pkgs/development/python-modules/attn-gym/default.nix
+++ b/pkgs/development/python-modules/attn-gym/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "attn-gym";
-  version = "0.0.21";
+  version = "0.0.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "attention-gym";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0HWi0x/Haf82n6QYpMVjAOYI2KoVIzSRE3FOc3nihpw=";
+    hash = "sha256-WIceBqFtH6tVLcrem9DbJy56W5H0pt7+g3vyRqB0FsE=";
   };
 
   env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
