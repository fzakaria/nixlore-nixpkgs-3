From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pngloss: fix version
Date: Thu, 24 Dec 2026 22:38:25 +0000
Message-ID: <607071.patch.dab9c597519a@nixpkgs.nixlore.dev>
In-Reply-To: <607071@nixpkgs.nixlore.dev>
References: <607071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607071/commits/dab9c597519a649ce01a4b2896351f604db0b583
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngloss/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pn/pngloss/package.nix b/pkgs/by-name/pn/pngloss/package.nix
index b840fc2c50f0..4c27e6214a7a 100644
--- a/pkgs/by-name/pn/pngloss/package.nix
+++ b/pkgs/by-name/pn/pngloss/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "pngloss";
-  version = "unstable-2020-11-25";
+  version = "1.0-unstable-2020-11-25";
 
   src = fetchFromGitHub {
     owner = "foobaz";
