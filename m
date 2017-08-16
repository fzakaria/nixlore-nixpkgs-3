From: "Ryan Bernstein" <ryanbernstein1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poretools: version number to commit date
Date: Wed, 16 Aug 2017 16:47:57 +0000
Message-ID: <28320.patch.749e702a4602@nixpkgs.nixlore.dev>
In-Reply-To: <28320@nixpkgs.nixlore.dev>
References: <28320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28320/commits/749e702a4602f53f882ff71f43f21cd5f65b1bb1
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/poretools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/poretools/default.nix b/pkgs/applications/science/biology/poretools/default.nix
index 520c508e2ac1..3bb9ea06fd46 100755
--- a/pkgs/applications/science/biology/poretools/default.nix
+++ b/pkgs/applications/science/biology/poretools/default.nix
@@ -2,7 +2,7 @@
 
 pythonPackages.buildPythonPackage rec {
   pname = "poretools";
-  version = "0.6.0";
+  version = "unstable-2016-07-10";
   name = "${pname}-${version}";
 
   src = fetchFromGitHub {
