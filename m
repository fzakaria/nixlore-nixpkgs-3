From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] fixup! [WIP] papis: init at 0.5.0
Date: Sun, 17 Dec 2017 14:34:49 +0000
Message-ID: <32760.patch.6d813e3e21f1@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/6d813e3e21f1dcd087ef41cc364519cf1700d8ca
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/papis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/papis/default.nix b/pkgs/applications/office/papis/default.nix
index 008027895344..fb9de30719e7 100644
--- a/pkgs/applications/office/papis/default.nix
+++ b/pkgs/applications/office/papis/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3Packages, pkgs }:
+{ lib, fetchFromGitHub, python3Packages }:
 
 python3Packages.buildPythonPackage rec {
   name = "papis-${version}";
