From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enzyme: 0.0.312 -> 0.0.318
Date: Thu, 17 Dec 2026 19:42:18 +0000
Message-ID: <603902.patch.48fe2917ca16@nixpkgs.nixlore.dev>
In-Reply-To: <603902@nixpkgs.nixlore.dev>
References: <603902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603902/commits/48fe2917ca16373c20c9481298a9073e55d24844
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enzyme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
index bcbf4aea543c..87b2fc9fbaa5 100644
--- a/pkgs/by-name/en/enzyme/package.nix
+++ b/pkgs/by-name/en/enzyme/package.nix
@@ -7,13 +7,13 @@
 }:
 llvmPackages.stdenv.mkDerivation rec {
   pname = "enzyme";
-  version = "0.0.312";
+  version = "0.0.318";
 
   src = fetchFromGitHub {
     owner = "EnzymeAD";
     repo = "Enzyme";
     rev = "v${version}";
-    hash = "sha256-RzwOKFhGCS9rd/cORwgHhFJfaXbRdr/TFhK6oOProvk=";
+    hash = "sha256-+1P+hRAkoR4ORcKI06GiysKNvlv6ur7sFClKYWTsTSo=";
   };
 
   postPatch = ''
