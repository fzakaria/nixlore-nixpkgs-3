From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basicswap: 0.19.6 -> 0.19.7
Date: Tue, 29 Dec 2026 11:10:03 +0000
Message-ID: <608881.patch.8c12ac06ebc2@nixpkgs.nixlore.dev>
In-Reply-To: <608881@nixpkgs.nixlore.dev>
References: <608881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608881/commits/8c12ac06ebc28abcc8f52ec2086a73be11280fc3
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index 60ffa906bd96..828797910a60 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -55,14 +55,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "basicswap";
-  version = "0.19.6";
+  version = "0.19.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "basicswap";
     repo = "basicswap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jMR97W6TQ4A8FSPkfqwpl3ZYSHawHgSZuexKLTQCatE=";
+    hash = "sha256-hh+/hTrlnqhz/eso0DZ4KynOD93l8bh6YAGKpxktq/o=";
   };
 
   postPatch = ''
