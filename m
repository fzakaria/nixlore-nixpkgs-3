From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] a52dec: 0.8.0 -> 0.8.1
Date: Thu, 31 Dec 2026 15:50:11 +0000
Message-ID: <609873.patch.d7bc37125c11@nixpkgs.nixlore.dev>
In-Reply-To: <609873@nixpkgs.nixlore.dev>
References: <609873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609873/commits/d7bc37125c1107bafc61617202c9341ad6ce1107
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/a5/a52dec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/a5/a52dec/package.nix b/pkgs/by-name/a5/a52dec/package.nix
index 1cd69b032794..59cd2c3478f0 100644
--- a/pkgs/by-name/a5/a52dec/package.nix
+++ b/pkgs/by-name/a5/a52dec/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "a52dec";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitLab {
     domain = "git.adelielinux.org";
     owner = "community";
     repo = "a52dec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z4riiwetJkhQYa+AD8qOiwB1+cuLbOyN/g7D8HM8Pkw=";
+    hash = "sha256-jhfv3PGCrMEFfDXlICublsmKhvdOJwFqbG17ElohsZE=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
