From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screen-message: 0.29 -> 0.29-unstable-2025-12-19
Date: Thu, 31 Dec 2026 22:07:37 +0000
Message-ID: <609971.patch.4eff9a13ae79@nixpkgs.nixlore.dev>
In-Reply-To: <609971@nixpkgs.nixlore.dev>
References: <609971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609971/commits/4eff9a13ae793a2784801dd1ba208bea474f5126
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nomeata/screen-message/compare/0.29...0.29-unstable-2025-12-19
---
 pkgs/by-name/sc/screen-message/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/screen-message/package.nix b/pkgs/by-name/sc/screen-message/package.nix
index 9599ab7d5381..f617f3bd2f64 100644
--- a/pkgs/by-name/sc/screen-message/package.nix
+++ b/pkgs/by-name/sc/screen-message/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "screen-message";
-  version = "0.29";
+  version = "0.29-unstable-2025-12-19";
 
   src = fetchFromGitHub {
     owner = "nomeata";
     repo = "screen-message";
     rev = finalAttrs.version;
-    hash = "sha256-fwKle+aXZuiNo5ksrigj7BGLv2fUILN2GluHHZ6co6s=";
+    hash = "sha256-MHQwkl4yFq+vDX5WIOh7Y3tKpmoz4WxrmBgecGJWk9Y=";
   };
 
   nativeBuildInputs = [
