From: "Eric Ren" <546296+rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] updated sha256 hash
Date: Sat, 05 Oct 2019 19:55:19 +0000
Message-ID: <70489.patch.f8a71878806b@nixpkgs.nixlore.dev>
In-Reply-To: <70489@nixpkgs.nixlore.dev>
References: <70489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70489/commits/f8a71878806bff4c02a44767c6e149f43b9c556c
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/argbash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/argbash/default.nix b/pkgs/development/tools/misc/argbash/default.nix
index 8a4b136b9c07..b8e3ff4a9dfe 100644
--- a/pkgs/development/tools/misc/argbash/default.nix
+++ b/pkgs/development/tools/misc/argbash/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     owner = "matejak";
     repo = "argbash";
     rev = "${version}";
-    sha256 = "0jzfr2w5pza33mvw6hq6rm1vjgrfy95dp4421403jnji3ziwgf0w";
+    sha256 = "0zara7v3pnwiwkpb0x0g37pxhmim4425q4gba712f6djj115r1mr";
   };
 
   sourceRoot = "${src}/resources";
