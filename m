From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ft2-clone: 2.31 -> 2.32
Date: Fri, 18 Dec 2026 08:50:05 +0000
Message-ID: <604104.patch.2cae42e4b5fc@nixpkgs.nixlore.dev>
In-Reply-To: <604104@nixpkgs.nixlore.dev>
References: <604104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604104/commits/2cae42e4b5fce337f20952a508bb5853d9f7961e
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/8bitbubsy/ft2-clone/compare/v2.31...v2.32
---
 pkgs/by-name/ft/ft2-clone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ft/ft2-clone/package.nix b/pkgs/by-name/ft/ft2-clone/package.nix
index 418926a13f4f..eb97bf11a0d2 100644
--- a/pkgs/by-name/ft/ft2-clone/package.nix
+++ b/pkgs/by-name/ft/ft2-clone/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ft2-clone";
-  version = "2.31";
+  version = "2.32";
 
   src = fetchFromGitHub {
     owner = "8bitbubsy";
     repo = "ft2-clone";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dMSRzFAcWD9asxOALz2bH6z49dVYqWsQKXYiID7WFa4=";
+    hash = "sha256-AqnbGy8Sq9nxlu0VGqaXPxCPGYzAbnUbR98N9ilbuWI=";
   };
 
   nativeBuildInputs = [ cmake ];
