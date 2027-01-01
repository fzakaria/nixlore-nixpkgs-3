From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openthread-border-router: 2026.11.0 -> 2027.01.0
Date: Fri, 01 Jan 2027 22:28:55 +0000
Message-ID: <610325.patch.2549ae164f7e@nixpkgs.nixlore.dev>
In-Reply-To: <610325@nixpkgs.nixlore.dev>
References: <610325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610325/commits/2549ae164f7e363926b36a6ab982946a8a87d5f6
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/openthread/ot-br-posix/releases/tag/v2027.01.0
* diff: https://github.com/openthread/ot-br-posix/compare/v2026.11.0...v2027.01.0
---
 pkgs/by-name/op/openthread-border-router/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index 281a45bb5c12..c5e56a42dcb5 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openthread-border-router";
-  version = "2026.11.0";
+  version = "2027.01.0";
 
   src = fetchFromGitHub {
     owner = "openthread";
     repo = "ot-br-posix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bjzfi2w3atDCWMJwZ71nDx2SCDrkNZsujOmtsLMjaEA=";
+    hash = "sha256-W7k5/+P8mNG1H2521AeqViDrGH0BtRSUueRN1sBqR5Y=";
     fetchSubmodules = true;
   };
 
