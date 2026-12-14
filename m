From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] luciole: 1.1.0 -> 1.2.0
Date: Mon, 14 Dec 2026 16:49:56 +0000
Message-ID: <602393.patch.e302861dce34@nixpkgs.nixlore.dev>
In-Reply-To: <602393@nixpkgs.nixlore.dev>
References: <602393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602393/commits/e302861dce340fe24b842bcb296d1df75d9e7d5e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://noctalia.dev/changelogs/luciole/v1.2.0
---
 pkgs/by-name/lu/luciole/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
index 005a9ae1bbdb..fc2e6ec39822 100644
--- a/pkgs/by-name/lu/luciole/package.nix
+++ b/pkgs/by-name/lu/luciole/package.nix
@@ -44,7 +44,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "luciole";
-  version = "1.1.0";
+  version = "1.2.0";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "noctalia-dev";
     repo = "luciole";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xAcx7kw0XKDF33/76PbunuN19CEMWNm08Wsde/cvU48=";
+    hash = "sha256-OrLo4gV0JF9kNYSeZpy0Vk8KW3YjuUJMsdZsdd/wTZQ=";
   };
 
   nativeBuildInputs = [
