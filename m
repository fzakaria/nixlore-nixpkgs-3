From: "Thibaut Bracquart" <202062783+tbracquart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luciole: 1.2.0 -> 1.3.0
Date: Tue, 22 Dec 2026 16:51:37 +0000
Message-ID: <606031.patch.792e6139fe55@nixpkgs.nixlore.dev>
In-Reply-To: <606031@nixpkgs.nixlore.dev>
References: <606031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606031/commits/792e6139fe5558c633c98b6e9592470520c2c554
X-GitHub-Login: tbracquart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Muse (Muse Spark 1.3)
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
