From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt-llm: 0.11.0 -> 0.12.0
Date: Tue, 29 Dec 2026 09:50:04 +0000
Message-ID: <608862.patch.dfc5de66129f@nixpkgs.nixlore.dev>
In-Reply-To: <608862@nixpkgs.nixlore.dev>
References: <608862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608862/commits/dfc5de66129f78f6111c9a6ae2108f99d9f5ac17
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jesdga95/basalt/compare/v0.11.0...v0.12.0

Changelog: https://github.com/jesdga95/basalt/releases/tag/v0.12.0
---
 pkgs/by-name/ba/basalt-llm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basalt-llm/package.nix b/pkgs/by-name/ba/basalt-llm/package.nix
index 59c4d2458296..646ddb740d7d 100644
--- a/pkgs/by-name/ba/basalt-llm/package.nix
+++ b/pkgs/by-name/ba/basalt-llm/package.nix
@@ -41,7 +41,7 @@ let
 in
 backendStdenv.mkDerivation (finalAttrs: {
   pname = "basalt-llm";
-  version = "0.11.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -50,7 +50,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "jesdga95";
     repo = "basalt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SBGgMr8dFqjpqv6jgAZiVTG3oJzPfXgNJAOaTzDZ9BY=";
+    hash = "sha256-SktTP8svKizvH5j4sjXiAiG0ux7fvUBNgEiZUMunPRg=";
   };
 
   nativeBuildInputs = [
