From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python314Packages.kokoro: fix version date
Date: Thu, 21 May 2026 14:28:46 +0000
Message-ID: <522675.patch.784d3254ab0e@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/784d3254ab0ecab15696441fcd5cf4fe09fd3e3d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hexgrad/kokoro/commit/2668b2e279d0f94977995230e523b0183763f30e was made at 2025-05-03
---
 pkgs/development/python-modules/kokoro/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kokoro/default.nix b/pkgs/development/python-modules/kokoro/default.nix
index 11081dae7a5d..28e3ee5bdd90 100644
--- a/pkgs/development/python-modules/kokoro/default.nix
+++ b/pkgs/development/python-modules/kokoro/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage {
   pname = "kokoro";
-  version = "0-unstable-2025-06-16";
+  version = "0-unstable-2025-05-03";
   pyproject = true;
 
   src = fetchFromGitHub {
