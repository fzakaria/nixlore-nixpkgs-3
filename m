From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmus: 2.12.0 -> 2.13.1
Date: Wed, 28 Oct 2026 18:39:01 +0000
Message-ID: <580184.patch.ce15c7967eb8@nixpkgs.nixlore.dev>
In-Reply-To: <580184@nixpkgs.nixlore.dev>
References: <580184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580184/commits/ce15c7967eb867d7352a55a12d68d02018a171b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmus/package.nix b/pkgs/by-name/cm/cmus/package.nix
index ab1d92cca55f..93cb0cab9635 100644
--- a/pkgs/by-name/cm/cmus/package.nix
+++ b/pkgs/by-name/cm/cmus/package.nix
@@ -129,13 +129,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cmus";
-  version = "2.12.0";
+  version = "2.13.1";
 
   src = fetchFromGitHub {
     owner = "cmus";
     repo = "cmus";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8hgibGtkiwzenMI9YImIApRmw2EzTwE6RhglALpUkp4=";
+    hash = "sha256-40ycqmRumaS6c8L2aQnJcuewgL8zXAcyaJVprf5qDJs=";
   };
 
   nativeBuildInputs = [ pkg-config ];
