From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oelint-adv: 9.14.2 -> 9.15.2
Date: Sun, 13 Dec 2026 23:35:32 +0000
Message-ID: <602119.patch.1f6b77fcc2b4@nixpkgs.nixlore.dev>
In-Reply-To: <602119@nixpkgs.nixlore.dev>
References: <602119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602119/commits/1f6b77fcc2b4d97455b28c057b17d6836f461a72
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.14.3
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.15.0
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.15.1
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.15.2

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/oe/oelint-adv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
index c44d42842ef7..0572bf61d6e6 100644
--- a/pkgs/by-name/oe/oelint-adv/package.nix
+++ b/pkgs/by-name/oe/oelint-adv/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "oelint-adv";
-  version = "9.14.2";
+  version = "9.15.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-adv";
     tag = finalAttrs.version;
-    hash = "sha256-llheZpVu1vEkMWTAJgLfgdnkQzvuQ3LHrBRV7kRgcxE=";
+    hash = "sha256-nbGcGZVruSrp83C6Px5ywozw9XAPUyE1M8zkR3CKc/A=";
   };
 
   postPatch = ''
