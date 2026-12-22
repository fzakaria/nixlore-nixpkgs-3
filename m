From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/71] ocamlPackages.ounit: enable structuredAttrs
Date: Tue, 22 Dec 2026 14:04:43 +0000
Message-ID: <605990.patch.146954f8d442@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/146954f8d4420315ea51e7c225e65ee1db4d6d26
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ounit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/ounit/default.nix b/pkgs/development/ocaml-modules/ounit/default.nix
index c03c1673a652..d03e3193e37a 100644
--- a/pkgs/development/ocaml-modules/ounit/default.nix
+++ b/pkgs/development/ocaml-modules/ounit/default.nix
@@ -22,4 +22,5 @@ stdenv.mkDerivation {
 
   installTargets = "install-ounit version='${ounit2.version}'";
 
+  __structuredAttrs = true;
 }
