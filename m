From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrangel: 8.2.0 -> 8.3.0
Date: Thu, 17 Dec 2026 23:50:38 +0000
Message-ID: <604005.patch.cdb9db08ffc4@nixpkgs.nixlore.dev>
In-Reply-To: <604005@nixpkgs.nixlore.dev>
References: <604005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604005/commits/cdb9db08ffc43f4fbf04e701b073f15a6abee97b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdrangel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index c194347b43f5..e14f2d70ae7d 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -48,13 +48,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdrangel";
-  version = "8.2.0";
+  version = "8.3.0";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h4gn/uMQcwS1pn7F4o72H6OXGjh2BRu6c0+TM8+YhR8=";
+    hash = "sha256-nx2CMbwbQk56tgPFp2aPdFrMKvWR5rKd2lT+VJL5xho=";
   };
 
   # FindAptDec sets AptDec_FOUND but plugins/channelrx checks APT_FOUND,
