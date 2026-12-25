From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddgr: 2.2 -> 2.3
Date: Fri, 25 Dec 2026 07:00:36 +0000
Message-ID: <607136.patch.71cd90a1e91d@nixpkgs.nixlore.dev>
In-Reply-To: <607136@nixpkgs.nixlore.dev>
References: <607136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607136/commits/71cd90a1e91d1b41f5caad0356f2f06a420460fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddgr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddgr/package.nix b/pkgs/by-name/dd/ddgr/package.nix
index b59940213ad2..2a68b7cf9396 100644
--- a/pkgs/by-name/dd/ddgr/package.nix
+++ b/pkgs/by-name/dd/ddgr/package.nix
@@ -7,14 +7,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.2";
+  version = "2.3";
   pname = "ddgr";
 
   src = fetchFromGitHub {
     owner = "jarun";
     repo = "ddgr";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-88cCQm3eViy0OwSyCTlnW7uuiFwz2/6Wz45QzxCgXxg=";
+    sha256 = "sha256-j1MZuvfCPGU3CiS7QODRf99jxJF1OvXA1fiH+6RhoIM=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
