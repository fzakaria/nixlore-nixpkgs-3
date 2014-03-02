From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ktap: Update to 0.5-e7a38ef0
Date: Sun, 02 Mar 2014 12:19:23 +0000
Message-ID: <1867.patch.73bcce319b58@nixpkgs.nixlore.dev>
In-Reply-To: <1867@nixpkgs.nixlore.dev>
References: <1867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1867/commits/73bcce319b5836808788ff024b887b46620b07af
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new, useful net library as well.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/os-specific/linux/ktap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/ktap/default.nix b/pkgs/os-specific/linux/ktap/default.nix
index 21996e26131b..7a54f0aeebef 100644
--- a/pkgs/os-specific/linux/ktap/default.nix
+++ b/pkgs/os-specific/linux/ktap/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "ktap-${version}";
-  version = "0.5-7ee59b19";
+  version = "0.5-e7a38ef0";
   src = fetchgit {
     url    = "https://github.com/ktap/ktap.git";
-    rev    = "7ee59b19d536fd3d3164ff0a0623faff827e5d97";
-    sha256 = "0a46836469d0afb088e72fd6310406a86c487d17bac40e390cec8bc869e7379c";
+    rev    = "e7a38ef06bec9a651c9e8bdb3ad66a104210d475";
+    sha256 = "07acf20e1926d3afd89b13855154b8cc792c57261e7d3cae2da70cb08844f9c8";
   };
 
   buildPhase = ''
