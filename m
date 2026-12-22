From: "Thibaut Bracquart" <202062783+tbracquart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luciole: 1.2.0 -> 1.3.0
Date: Tue, 22 Dec 2026 15:47:53 +0000
Message-ID: <606012.patch.02471b6083ca@nixpkgs.nixlore.dev>
In-Reply-To: <606012@nixpkgs.nixlore.dev>
References: <606012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606012/commits/02471b6083ca99a973da42c9fa4d3c5722ba0007
X-GitHub-Login: tbracquart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luciole/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luciole/package.nix b/pkgs/by-name/lu/luciole/package.nix
index fc2e6ec39822..7d8588c9c89e 100644
--- a/pkgs/by-name/lu/luciole/package.nix
+++ b/pkgs/by-name/lu/luciole/package.nix
@@ -44,7 +44,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "luciole";
-  version = "1.2.0";
+  version = "1.3.0";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "noctalia-dev";
     repo = "luciole";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OrLo4gV0JF9kNYSeZpy0Vk8KW3YjuUJMsdZsdd/wTZQ=";
+    hash = "sha256-gYDbi+9Ljy+xsvdeybLBd1XZ0yYAG3+ZpbOVKqJK5lQ=";
   };
 
   nativeBuildInputs = [
