From: "Jona Stubbe" <nixos@crystalgamma.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] stdenv: add another pair of quotes for consistency
Date: Sun, 19 Aug 2018 15:28:00 +0000
Message-ID: <45340.patch.ac2684cf77f4@nixpkgs.nixlore.dev>
In-Reply-To: <45340@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340/commits/ac2684cf77f43c6af1cfc67aafc8d665b301aeba
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index b93f20bfa222..210e0439c0b8 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -47,7 +47,7 @@ in
     "aarch64-linux" = stagesLinux;
     "mipsel-linux" = stagesLinux;
     "powerpc-linux" = /* stagesLinux */ stagesNative;
-    powerpc64le-linux = stagesLinux;
+    "powerpc64le-linux" = stagesLinux;
     "x86_64-darwin" = stagesDarwin;
     "x86_64-solaris" = stagesNix;
     "i686-cygwin" = stagesNative;
