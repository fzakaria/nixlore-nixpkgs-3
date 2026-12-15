From: =?utf-8?q?Anders_Bj=C3=B8rnkj=C3=A6r_Bennedsgaard?= <abbennedsgaard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: 0.13.13 -> 0.13.15
Date: Tue, 15 Dec 2026 11:14:55 +0000
Message-ID: <602724.patch.996d192688fc@nixpkgs.nixlore.dev>
In-Reply-To: <602724@nixpkgs.nixlore.dev>
References: <602724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602724/commits/996d192688fcd84fe8150fded2ba7997a7a5c79f
X-GitHub-Login: AndersBennedsgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/astral-sh/uv/releases/tag/0.13.15

Assisted-by: Claude Code:claude-sonnet-5-5
---
 pkgs/by-name/uv/uv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 5c4b4355ea38..50682e08d319 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -22,17 +22,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uv";
-  version = "0.13.13";
+  version = "0.13.15";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     tag = finalAttrs.version;
-    hash = "sha256-wxyuVg9BnR1qBpZgWU+MPhLgElFRDcVXz+etXde6mP8=";
+    hash = "sha256-j1YJwtoTtJAsz6DnIe1gMJl2rNIMUEY0MOKyM7pexKg=";
   };
 
-  cargoHash = "sha256-L69h9+Sb0mDMWPnTwE5C2+cT6hznmZr/z82g2Hu3RX0=";
+  cargoHash = "sha256-YyUlc4EgHJu3c6e2I/TYT3r7h3JMlKEsdKwJaenLRUs=";
 
   buildInputs = [
     aws-lc
