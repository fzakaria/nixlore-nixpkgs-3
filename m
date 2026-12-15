From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basicswap: 0.19.5 -> 0.19.6
Date: Tue, 15 Dec 2026 15:36:13 +0000
Message-ID: <602817.patch.69b4f91af98b@nixpkgs.nixlore.dev>
In-Reply-To: <602817@nixpkgs.nixlore.dev>
References: <602817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602817/commits/69b4f91af98be30b4809a68615b54f84da56018b
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index 2e1ed3522a17..60ffa906bd96 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -55,14 +55,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "basicswap";
-  version = "0.19.5";
+  version = "0.19.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "basicswap";
     repo = "basicswap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RyRgYUOg9U/A8xvuU4naSvmZMuACjiIXpgE8StvdPZQ=";
+    hash = "sha256-jMR97W6TQ4A8FSPkfqwpl3ZYSHawHgSZuexKLTQCatE=";
   };
 
   postPatch = ''
