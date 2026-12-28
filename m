From: "netali" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.reprshed: adjust pname to fix metadata check
Date: Mon, 28 Dec 2026 19:53:17 +0000
Message-ID: <608632.patch.b59330e84b5b@nixpkgs.nixlore.dev>
In-Reply-To: <608632@nixpkgs.nixlore.dev>
References: <608632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608632/commits/b59330e84b5b82678fae9ffb95291c0dea31d80e
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reprshed/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reprshed/default.nix b/pkgs/development/python-modules/reprshed/default.nix
index cda1c09028c9..ade093fcf3b1 100644
--- a/pkgs/development/python-modules/reprshed/default.nix
+++ b/pkgs/development/python-modules/reprshed/default.nix
@@ -5,7 +5,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "python-reprshed";
+  pname = "reprshed";
   version = "1.0.6";
   format = "setuptools";
 
