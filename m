From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: 1.13.12 -> 1.13.13
Date: Tue, 22 Dec 2026 19:51:42 +0000
Message-ID: <606095.patch.a7cdb351adab@nixpkgs.nixlore.dev>
In-Reply-To: <606095@nixpkgs.nixlore.dev>
References: <606095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606095/commits/a7cdb351adab6c0a29788919411e2314af68ca31
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.13.12...v1.13.13

Changelog: https://github.com/opentofu/opentofu/blob/v1.13.13/CHANGELOG.md
(cherry picked from commit f16599bbfa4a65a3e82f572e3466e18633ba874a)
---
 pkgs/by-name/op/opentofu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 5119bafc0ad0..990b731ceedf 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -16,13 +16,13 @@
 let
   package = buildGoModule (finalAttrs: {
     pname = "opentofu";
-    version = "1.13.12";
+    version = "1.13.13";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-NB1OTQ8zo8wYt71mllJ03Baq+T41Dq+fVlbgPblcBng=";
+      hash = "sha256-I+FujHhIL5Os749Ax0HaqoEM2XKdln0WkFHMW5G60IA=";
     };
 
     vendorHash = "sha256-N9ZaS/6VvIdPPm5U6K+sTqh3PpRvV8KmKJo7dxL56hI=";
