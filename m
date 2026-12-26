From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skills: 1.11.0 -> 1.12.2
Date: Sat, 26 Dec 2026 07:49:39 +0000
Message-ID: <607547.patch.cc6d251cee26@nixpkgs.nixlore.dev>
In-Reply-To: <607547@nixpkgs.nixlore.dev>
References: <607547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607547/commits/cc6d251cee261b57697e347559b5997dbf2e1f54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skills/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skills/package.nix b/pkgs/by-name/sk/skills/package.nix
index 36b534969880..55afe29a3a5e 100644
--- a/pkgs/by-name/sk/skills/package.nix
+++ b/pkgs/by-name/sk/skills/package.nix
@@ -14,20 +14,20 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "skills";
-  version = "1.11.0";
+  version = "1.12.2";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "skills";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-47CkmTmZz4y48XY4RCTQylELMxalOEHh9jiK1UDfI70=";
+    hash = "sha256-fQuCFg99ad0lXPYtwUW8mtLqEOwJk3AzcC83uXc89nw=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     fetcherVersion = 3;
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    hash = "sha256-iCg3rsW6SYgbcAF+bu8pHak/gj8HRJkkpQtnntbNHxQ=";
+    hash = "sha256-WYHpYcgbY8ltgd+4Gvco+Wc3ahmvWLIW0ArT6uiIngo=";
   };
 
   nativeBuildInputs = [
