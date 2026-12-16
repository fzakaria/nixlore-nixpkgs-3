From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xemu: 0.8.140 -> 0.8.141
Date: Wed, 16 Dec 2026 16:35:46 +0000
Message-ID: <603263.patch.f64be0a04eb0@nixpkgs.nixlore.dev>
In-Reply-To: <603263@nixpkgs.nixlore.dev>
References: <603263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603263/commits/f64be0a04eb0e520cef45c929f542d60c027984c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216163546.vq2fP5C6APXiZW6CkK7gYJdoxj7Rxlh-J-hzORZkb6I@z>

---
 pkgs/by-name/xe/xemu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index cd3b7ed71073..8307cdbfc8a6 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xemu";
-  version = "0.8.140";
+  version = "0.8.141";
 
   src = fetchFromGitHub {
     owner = "xemu-project";
     repo = "xemu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o5Jl4BjSa3T9bw414UjkVlvYqHiuCHBT1q/aAnlwU3I=";
+    hash = "sha256-PynYA+Bae/mzdIZUptJRVkQCgX048PyI95Xogkk9OYQ=";
 
     nativeBuildInputs = [
       git
