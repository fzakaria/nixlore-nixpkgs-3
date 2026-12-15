From: "Matthew Brunelle" <ciferkey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-nixos: 3.0.2 -> 3.1.2
Date: Tue, 15 Dec 2026 02:03:56 +0000
Message-ID: <602602.patch.d3bbfb999a41@nixpkgs.nixlore.dev>
In-Reply-To: <602602@nixpkgs.nixlore.dev>
References: <602602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602602/commits/d3bbfb999a41da618dcaad629275cd9b867e0d47
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-nixos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
index f2599815a844..7ad2dea3e201 100644
--- a/pkgs/by-name/mc/mcp-nixos/package.nix
+++ b/pkgs/by-name/mc/mcp-nixos/package.nix
@@ -13,14 +13,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-nixos";
-  version = "3.0.2";
+  version = "3.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "utensils";
     repo = "mcp-nixos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dugBcQqUWItvuO3VYFANm/istcVwGilwzZ33cfaSW3g=";
+    hash = "sha256-jkpVeiqOnYiMXIzF9P3hRuJoLXDbshLzRqhwc+JqDsY=";
   };
 
   build-system = [ pythonPackages.hatchling ];
