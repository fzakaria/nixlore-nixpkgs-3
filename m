From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srtp: 2.8.1 -> 2.8.2
Date: Tue, 17 Nov 2026 21:07:30 +0000
Message-ID: <589637.patch.a5739799348d@nixpkgs.nixlore.dev>
In-Reply-To: <589637@nixpkgs.nixlore.dev>
References: <589637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589637/commits/a5739799348dd18acaca778adcb1b28cbc07275f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/cisco/libsrtp/compare/v2.8.1...v2.8.2
---
 pkgs/by-name/sr/srtp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sr/srtp/package.nix b/pkgs/by-name/sr/srtp/package.nix
index e917d7b948ca..fb447a55b1d4 100644
--- a/pkgs/by-name/sr/srtp/package.nix
+++ b/pkgs/by-name/sr/srtp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libsrtp";
-  version = "2.8.1";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "cisco";
     repo = "libsrtp";
     rev = "v${version}";
-    sha256 = "sha256-kLuz3gPVDhm1fzcrXL4xky+hrTprJbcxgQCyb4nVThQ=";
+    sha256 = "sha256-d4PMMtIMd5mRuJs60OyY5Rlf2DYYjLP+ZyjBmoygzYU=";
   };
 
   outputs = [
