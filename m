From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] srtp: 2.8.1 -> 2.8.2
Date: Mon, 21 Dec 2026 06:13:44 +0000
Message-ID: <605356.patch.7118594e62aa@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/7118594e62aa728974ba1bb72e59e7f2f512c18a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/cisco/libsrtp/compare/v2.8.1...v2.8.2
---
 pkgs/by-name/sr/srtp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sr/srtp/package.nix b/pkgs/by-name/sr/srtp/package.nix
index af35dd735ac6..69a0cb37ce44 100644
--- a/pkgs/by-name/sr/srtp/package.nix
+++ b/pkgs/by-name/sr/srtp/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsrtp";
-  version = "2.8.1";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "cisco";
     repo = "libsrtp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kLuz3gPVDhm1fzcrXL4xky+hrTprJbcxgQCyb4nVThQ=";
+    hash = "sha256-d4PMMtIMd5mRuJs60OyY5Rlf2DYYjLP+ZyjBmoygzYU=";
   };
 
   outputs = [
