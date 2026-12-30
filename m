From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: 0.6.0 -> 0.6.1
Date: Wed, 30 Dec 2026 09:14:12 +0000
Message-ID: <609349.patch.37bf85b8a89f@nixpkgs.nixlore.dev>
In-Reply-To: <609349@nixpkgs.nixlore.dev>
References: <609349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609349/commits/37bf85b8a89fb49cfe45a151b3692816457d40ea
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/raphamorim/rio/blob/v0.6.1/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ri/rio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 0814483d0d17..dd1faffbae06 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -53,16 +53,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rio";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "raphamorim";
     repo = "rio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y6mnqus/bPNASg1fm+xqIOyevvWEMIz70pq5kt3jw/w=";
+    hash = "sha256-UgqQnsljCcQliiuEwytplD5WYxL3aSv10S5fbuvUuFU=";
   };
 
-  cargoHash = "sha256-XDIWB8/B1+7cRJU1MCiNkDvsVSoFIkxo24umUwZapes=";
+  cargoHash = "sha256-M7k2gmusLquWzCGqyBTGpiPnLrmbnDC+2fmSTLHgDp0=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
