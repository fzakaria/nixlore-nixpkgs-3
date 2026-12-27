From: "Fridella Nythell" <git@frdl.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdformat-myst: pin to flit-core_3
Date: Sun, 27 Dec 2026 21:37:21 +0000
Message-ID: <608233.patch.84e20b7667f6@nixpkgs.nixlore.dev>
In-Reply-To: <608233@nixpkgs.nixlore.dev>
References: <608233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608233/commits/84e20b7667f687ed18c3dcc4869967541f3dd8d7
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mdformat-myst/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-myst/default.nix b/pkgs/development/python-modules/mdformat-myst/default.nix
index 5d6465b29b9a..c1b08601fa12 100644
--- a/pkgs/development/python-modules/mdformat-myst/default.nix
+++ b/pkgs/development/python-modules/mdformat-myst/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  flit-core,
+  flit-core_3,
 
   # dependencies
   mdformat,
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-y0zN47eK0UqTHx6ft/OrczAjdHdmPKIByCnz1c1JURQ=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   dependencies = [
     mdformat
