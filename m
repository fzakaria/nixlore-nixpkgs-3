From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ldaptor: add changelog to meta
Date: Thu, 17 Dec 2026 14:33:45 +0000
Message-ID: <603792.patch.41498d98c0f3@nixpkgs.nixlore.dev>
In-Reply-To: <603792@nixpkgs.nixlore.dev>
References: <603792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603792/commits/41498d98c0f3d4bc33daa2708e8ace375feec3b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ldaptor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ldaptor/default.nix b/pkgs/development/python-modules/ldaptor/default.nix
index a4ce76a3139d..9cd67d752613 100644
--- a/pkgs/development/python-modules/ldaptor/default.nix
+++ b/pkgs/development/python-modules/ldaptor/default.nix
@@ -42,6 +42,7 @@ buildPythonPackage rec {
   meta = {
     description = "Pure-Python Twisted library for LDAP";
     homepage = "https://github.com/twisted/ldaptor";
+    changelog = "https://github.com/twisted/ldaptor/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
