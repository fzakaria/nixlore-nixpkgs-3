From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oelint-adv: 9.14.2 -> 9.16.0
Date: Sun, 13 Dec 2026 23:35:32 +0000
Message-ID: <602119.patch.8757b822f9d3@nixpkgs.nixlore.dev>
In-Reply-To: <602119@nixpkgs.nixlore.dev>
References: <602119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602119/commits/8757b822f9d3971dd2e5c45d1cce7d1c89d19619
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.14.3
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.15.0
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.15.1
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.15.2
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.16.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/oe/oelint-adv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
index c44d42842ef7..310a55e4e910 100644
--- a/pkgs/by-name/oe/oelint-adv/package.nix
+++ b/pkgs/by-name/oe/oelint-adv/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "oelint-adv";
-  version = "9.14.2";
+  version = "9.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-adv";
     tag = finalAttrs.version;
-    hash = "sha256-llheZpVu1vEkMWTAJgLfgdnkQzvuQ3LHrBRV7kRgcxE=";
+    hash = "sha256-xiw2fTmF+dGm4oSAYrc9tfx4ynff7W+b1KFYSIJsMHE=";
   };
 
   postPatch = ''
