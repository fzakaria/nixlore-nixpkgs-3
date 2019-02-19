From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] this is not a released version
Date: Tue, 19 Feb 2019 14:30:02 +0000
Message-ID: <56054.patch.d4f634c30f82@nixpkgs.nixlore.dev>
In-Reply-To: <56054@nixpkgs.nixlore.dev>
References: <56054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56054/commits/d4f634c30f823f7591c4854b8970df6c86338ad9
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-whatsapp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mautrix-whatsapp/default.nix b/pkgs/servers/mautrix-whatsapp/default.nix
index 093420a4904e..ea3fbd58e2eb 100644
--- a/pkgs/servers/mautrix-whatsapp/default.nix
+++ b/pkgs/servers/mautrix-whatsapp/default.nix
@@ -1,7 +1,7 @@
 { stdenv, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  name = "mautrix-${version}";
+  name = "mautrix-unstable-${version}";
   version = "2019-02-11";
 
   goPackagePath = "maunium.net/go/mautrix-whatsapp";
