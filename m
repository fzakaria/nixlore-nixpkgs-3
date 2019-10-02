From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulnix: add missing setuptools dependency
Date: Wed, 02 Oct 2019 10:47:23 +0000
Message-ID: <70241.patch.01aa4bb7cb1e@nixpkgs.nixlore.dev>
In-Reply-To: <70241@nixpkgs.nixlore.dev>
References: <70241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70241/commits/01aa4bb7cb1ec6dba14ce9df17215f7f0fc07418
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More #68314 related breakage.
---
 pkgs/tools/security/vulnix/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/vulnix/default.nix b/pkgs/tools/security/vulnix/default.nix
index 2f7986c128b5..25d3e8d105b9 100644
--- a/pkgs/tools/security/vulnix/default.nix
+++ b/pkgs/tools/security/vulnix/default.nix
@@ -27,6 +27,7 @@ pythonPackages.buildPythonApplication rec {
     lxml
     pyyaml
     requests
+    setuptools
     toml
     zodb
   ]);
