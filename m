From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] osx-cpu-temp: fix version date
Date: Thu, 21 May 2026 14:28:00 +0000
Message-ID: <522675.patch.2e11a2adb6d0@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/2e11a2adb6d082258f89c89792c73d16a9308905
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lavoiesl/osx-cpu-temp/commit/6ec951be449badcb7fb84676bbc2c521e600e844 was made at 2019-05-17
---
 pkgs/by-name/os/osx-cpu-temp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osx-cpu-temp/package.nix b/pkgs/by-name/os/osx-cpu-temp/package.nix
index abc925244af4..9f42ad341600 100644
--- a/pkgs/by-name/os/osx-cpu-temp/package.nix
+++ b/pkgs/by-name/os/osx-cpu-temp/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "osx-cpu-temp";
-  version = "unstable-2020-12-04";
+  version = "unstable-2019-05-17";
 
   src = fetchFromGitHub {
     name = "osx-cpu-temp-source";
