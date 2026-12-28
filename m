From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libctl: 4.7.1 -> 4.7.2
Date: Mon, 28 Dec 2026 23:20:00 +0000
Message-ID: <608717.patch.9930ca3a3643@nixpkgs.nixlore.dev>
In-Reply-To: <608717@nixpkgs.nixlore.dev>
References: <608717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608717/commits/9930ca3a36434ed2976ddfdbdad8d9c7c4c3e32f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libctl/package.nix b/pkgs/by-name/li/libctl/package.nix
index 1f88648afd85..c2da3560b7d0 100644
--- a/pkgs/by-name/li/libctl/package.nix
+++ b/pkgs/by-name/li/libctl/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libctl";
-  version = "4.7.1";
+  version = "4.7.2";
 
   src = fetchFromGitHub {
     owner = "NanoComp";
     repo = "libctl";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-2Z/zFFhH2l+FDDhBCqPnvRYHUsNlfg7el+900hl6E8A=";
+    sha256 = "sha256-D/KZj0AurVn8ECu3sDRppEu0jFggH2NUyihiATyF69A=";
   };
 
   nativeBuildInputs = [
