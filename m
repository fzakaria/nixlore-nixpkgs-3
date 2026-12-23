From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] python3Packages.aiosendspin: 11.0.0 -> 14.0.0
Date: Wed, 23 Dec 2026 16:08:19 +0000
Message-ID: <606534.patch.3ae2a91a038b@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/3ae2a91a038b26737bec0ea8c346a81fff265102
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160819.aDz1CGry5ENwGw-wokrVPKXCTSGdnM3C8glhelUo2eI@z>

Diff: https://github.com/Sendspin/aiosendspin/compare/11.0.0...14.0.0

Changelog: https://github.com/Sendspin/aiosendspin/releases/tag/14.0.0
---
 pkgs/development/python-modules/aiosendspin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 7c829cb8bd18..8e85127795fd 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosendspin";
-  version = "11.0.0";
+  version = "14.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "aiosendspin";
     tag = finalAttrs.version;
-    hash = "sha256-MOwlHKmB8i4wXHkv+AlWeT61ClfW3uKAadv3W0qMV18=";
+    hash = "sha256-2Y7gIzLn71drgKVz6GppbDW82BCOhH5eoZmkf/wsVzY=";
   };
 
   postPatch = ''
