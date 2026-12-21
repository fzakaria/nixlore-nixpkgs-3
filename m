From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devilutionx: add iedame to maintainers
Date: Mon, 21 Dec 2026 18:43:27 +0000
Message-ID: <605647.patch.8067f394e6ea@nixpkgs.nixlore.dev>
In-Reply-To: <605647@nixpkgs.nixlore.dev>
References: <605647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605647/commits/8067f394e6ea9fe297feadac6136554ccaf680b4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/de/devilutionx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/devilutionx/package.nix b/pkgs/by-name/de/devilutionx/package.nix
index 316ea87d6fab..2c546b0a07f4 100644
--- a/pkgs/by-name/de/devilutionx/package.nix
+++ b/pkgs/by-name/de/devilutionx/package.nix
@@ -118,6 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.sustainableUse;
     maintainers = with lib.maintainers; [
       aanderse
+      iedame
     ];
     platforms = with lib.platforms; linux ++ darwin ++ windows;
   };
