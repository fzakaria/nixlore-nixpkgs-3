From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osx-cpu-temp: fix version
Date: Sat, 19 Dec 2026 02:08:58 +0000
Message-ID: <604479.patch.ec8985b7da55@nixpkgs.nixlore.dev>
In-Reply-To: <604479@nixpkgs.nixlore.dev>
References: <604479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604479/commits/ec8985b7da55b073deee3b49b05e791ae4a98e57
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osx-cpu-temp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osx-cpu-temp/package.nix b/pkgs/by-name/os/osx-cpu-temp/package.nix
index abc925244af4..e4ff7e50797c 100644
--- a/pkgs/by-name/os/osx-cpu-temp/package.nix
+++ b/pkgs/by-name/os/osx-cpu-temp/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "osx-cpu-temp";
-  version = "unstable-2020-12-04";
+  version = "1.1.0-unstable-2019-05-17";
 
   src = fetchFromGitHub {
     name = "osx-cpu-temp-source";
