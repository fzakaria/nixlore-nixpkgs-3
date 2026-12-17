From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gftools: 0.10.9 -> 0.10.10
Date: Thu, 17 Dec 2026 08:22:45 +0000
Message-ID: <603570.patch.2b9a1f026b5e@nixpkgs.nixlore.dev>
In-Reply-To: <603570@nixpkgs.nixlore.dev>
References: <603570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603570/commits/2b9a1f026b5e136f818ff5dde8c71b0a0f7a3fca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gftools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index bf2f44a93caf..0df093648f7a 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -60,14 +60,14 @@ let
 in
 buildPythonPackage rec {
   pname = "gftools";
-  version = "0.10.9";
+  version = "0.10.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "gftools";
     tag = "v${version}";
-    hash = "sha256-nttALMl5WbWdsmFbsLAKWkSWgpbEPQTNABV1v3navtY=";
+    hash = "sha256-7hNjer0bfc/g1AI052EWpM73XwT4cP9TrYa+rcU8Q6M=";
   };
 
   postPatch = ''
