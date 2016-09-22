From: "Alexandre Px" <al@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] change date format
Date: Thu, 22 Sep 2016 19:17:03 +0000
Message-ID: <18845.patch.4614d0560169@nixpkgs.nixlore.dev>
In-Reply-To: <18845@nixpkgs.nixlore.dev>
References: <18845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18845/commits/4614d056016940d2b090fa6f837bf7d22dbb306e
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/c14/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
index d76a45dca13c..c4fb7e1056d5 100644
--- a/pkgs/applications/networking/c14/default.nix
+++ b/pkgs/applications/networking/c14/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "c14-cli-${version}";
-  version = "20160909-${stdenv.lib.strings.substring 0 7 rev}";
+  version = "09092016-${stdenv.lib.strings.substring 0 7 rev}";
   rev = "e7c7c3cb214fd06df63530a4e861210e7a0a1b6c";
 
   goPackagePath = "github.com/online-net/c14-cli";
