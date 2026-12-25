From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 3.2.7 -> 3.2.9
Date: Fri, 25 Dec 2026 20:43:44 +0000
Message-ID: <607375.patch.9db804367909@nixpkgs.nixlore.dev>
In-Reply-To: <607375@nixpkgs.nixlore.dev>
References: <607375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607375/commits/9db804367909f705bc786aa0f844d813cbbd9d91
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v3.2.7...v3.2.9

Changelog: https://github.com/mistralai/mistral-vibe/blob/refs/tags/v3.2.9/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 6f997c80ce96..1b20c2e8928a 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.2.7";
+  version = "3.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rraFrAqBwbtKldgseTV3F/VSdCgjoGI8NeGIPeqNYhU=";
+    hash = "sha256-Jr0jh87Kdso+/gOH7TAIJZElKSw5OrUPnJ7IzuLpKIM=";
   };
 
   patches = [
