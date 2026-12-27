From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libuev: 2.4.1 -> 3.0.0
Date: Sun, 27 Dec 2026 20:13:23 +0000
Message-ID: <608201.patch.9c50dac63d57@nixpkgs.nixlore.dev>
In-Reply-To: <608201@nixpkgs.nixlore.dev>
References: <608201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608201/commits/9c50dac63d571f0c80d5588e40c36b351c43c5eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libuev/package.nix b/pkgs/by-name/li/libuev/package.nix
index 1be914e63662..f51ba07e1e47 100644
--- a/pkgs/by-name/li/libuev/package.nix
+++ b/pkgs/by-name/li/libuev/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libuev";
-  version = "2.4.1";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "libuev";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x1Sk7IuhlBQPFL7Rq4tmEanBxI/WaQ2L5fpUyEWOoi8=";
+    hash = "sha256-RvDkZkXBDbkTkb4hZDjMylLsa7hoMxp7kzMnKoR5szk=";
   };
 
   nativeBuildInputs = [
