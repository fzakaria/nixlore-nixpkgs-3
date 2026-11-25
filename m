From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc_cli: 1.85.2 -> 1.86.1
Date: Wed, 25 Nov 2026 01:18:35 +0000
Message-ID: <592772.patch.08a7e6495ead@nixpkgs.nixlore.dev>
In-Reply-To: <592772@nixpkgs.nixlore.dev>
References: <592772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592772/commits/08a7e6495eadffcc099ca09d89bb692138f4ae3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc_cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grpc_cli/package.nix b/pkgs/by-name/gr/grpc_cli/package.nix
index b0932d94f0f5..1e6e371ec249 100644
--- a/pkgs/by-name/gr/grpc_cli/package.nix
+++ b/pkgs/by-name/gr/grpc_cli/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "grpc_cli";
-  version = "1.85.2";
+  version = "1.86.1";
   src = fetchFromGitHub {
     owner = "grpc";
     repo = "grpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+/MeLfX8OKnh+qG+zI98aC8M59icyZ9uMDvQkyvrBBw=";
+    hash = "sha256-9vfr9FM0pZ8lMXYcV+t6qyyRWtQvPaqtBJUNgODa72E=";
     fetchSubmodules = true;
   };
   nativeBuildInputs = [
