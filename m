From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] coreboot-toolchain: 26.09 -> 26.12
Date: Fri, 01 Jan 2027 15:04:03 +0000
Message-ID: <610183.patch.36519fe26437@nixpkgs.nixlore.dev>
In-Reply-To: <610183@nixpkgs.nixlore.dev>
References: <610183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610183/commits/36519fe26437533bc5a92147fba090453bd8a9d4
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index d62d2a4c9393..e8ef3d0d9280 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -21,11 +21,11 @@ let
 
       stdenvNoCC.mkDerivation (finalAttrs: {
         pname = "coreboot-toolchain-${arch}";
-        version = "26.09";
+        version = "26.12";
 
         src = fetchzip {
           url = "https://coreboot.org/releases/coreboot-${finalAttrs.version}.tar.xz";
-          hash = "sha256-QnX9Ur0J9vxQQ3BdQDcqqEO3+5gyLgfCaGnWki6JXLM=";
+          hash = "sha256-6NrxCvWyigiYge5K/N1ZKNfYxZAuc5IW1NekwSm5898=";
         };
 
         archives = ./stable.nix;
