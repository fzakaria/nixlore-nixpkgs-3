From: "vipinus" <37501804+vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.6.1 -> 19.7.0
Date: Wed, 16 Dec 2026 12:08:47 +0000
Message-ID: <603172.patch.45a91a5a7cef@nixpkgs.nixlore.dev>
In-Reply-To: <603172@nixpkgs.nixlore.dev>
References: <603172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603172/commits/45a91a5a7cef70a99adfeca56554f8794446023f
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek Harness (deepseek-v4.1-flash)
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 5a3e77ff8f22..0f9197dd418d 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.6.1";
+  version = "19.7.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3WdVUYFe8QqFrCyjb9dN/yGjFq0yy/g2bV/VapfSib0=";
+    hash = "sha256-boTTS6Y9ZhNMQYoZVz8BOzJHTlGIkPQz2SFevGBkRFg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-evErL6Wt9dUruRStKxqUq6WfMKpyvzRXwZtNw7SaEEk=";
+    hash = "sha256-cskKX4hpunw/BJNL3FsUGfKTRclMhqW+CLPzy3/tUVQ=";
   };
 
   postPatch = ''
