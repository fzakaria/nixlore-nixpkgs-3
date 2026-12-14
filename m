From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] fixup! phosh-osk-data: init at 0.58.0
Date: Mon, 14 Dec 2026 21:29:06 +0000
Message-ID: <602501.patch.ebe60732e861@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/ebe60732e861f73e4f6e015f932c0344d0d9a9c6
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phosh-osk-data/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ph/phosh-osk-data/package.nix b/pkgs/by-name/ph/phosh-osk-data/package.nix
index 6035c90701ba..0f6b9196ab44 100644
--- a/pkgs/by-name/ph/phosh-osk-data/package.nix
+++ b/pkgs/by-name/ph/phosh-osk-data/package.nix
@@ -35,6 +35,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    inherit languages;
     updateScript = ./update.sh;
   };
 
