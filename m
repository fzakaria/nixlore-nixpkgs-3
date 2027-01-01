From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] opentofu: 1.13.13 -> 1.13.14
Date: Fri, 01 Jan 2027 09:52:18 +0000
Message-ID: <610097.patch.37adb499a026@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/37adb499a02693b16c1b53284215d8a1405dbc94
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.13.13...v1.13.14

Changelog: https://github.com/opentofu/opentofu/blob/v1.13.14/CHANGELOG.md
(cherry picked from commit ffbad8cc4ca796057842e90919283f4931421be3)
---
 pkgs/by-name/op/opentofu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 990b731ceedf..62f666f94ee4 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -16,13 +16,13 @@
 let
   package = buildGoModule (finalAttrs: {
     pname = "opentofu";
-    version = "1.13.13";
+    version = "1.13.14";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-I+FujHhIL5Os749Ax0HaqoEM2XKdln0WkFHMW5G60IA=";
+      hash = "sha256-HJQ76TM2+H0O4hDpYF4JsyFrWSKNV1f83ZfgyI6/jA0=";
     };
 
     vendorHash = "sha256-N9ZaS/6VvIdPPm5U6K+sTqh3PpRvV8KmKJo7dxL56hI=";
