From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syswatch: 0.14.8 -> 0.15.0
Date: Sat, 26 Dec 2026 11:18:36 +0000
Message-ID: <607603.patch.0110c1866e95@nixpkgs.nixlore.dev>
In-Reply-To: <607603@nixpkgs.nixlore.dev>
References: <607603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607603/commits/0110c1866e95eb2e0a3c776be5680978242a7283
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matthart1983/syswatch/compare/v0.14.8...v0.15.0

Changelog: https://github.com/matthart1983/syswatch/releases/tag/v0.15.0
---
 pkgs/by-name/sy/syswatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syswatch/package.nix b/pkgs/by-name/sy/syswatch/package.nix
index 222fda6a6a55..9a78bb0bccb9 100644
--- a/pkgs/by-name/sy/syswatch/package.nix
+++ b/pkgs/by-name/sy/syswatch/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syswatch";
-  version = "0.14.8";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "syswatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+6x7V7eQ5rk7uw4U9NcaQYmELZs6H3znLniZGKrIlgg=";
+    hash = "sha256-0f/172zyVK9p/lNDmVBxKXHkMNMo+KKVh4HsPkrWNss=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-sKi7SIcWthZt2n0hhyzziOBEg34QxcIZMo//a6yskWc=";
+  cargoHash = "sha256-ABW2S+fPIOViDea1edSc4DzKoDdwZPy5lyuchgLvGj8=";
 
   nativeBuildInputs = [ pkg-config ];
 
