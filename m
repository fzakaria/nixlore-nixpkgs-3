From: "Bert Moens" <bert.moens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rhvoice: add version to name
Date: Fri, 22 Dec 2017 14:45:11 +0000
Message-ID: <32979.patch.d80a767cc7f0@nixpkgs.nixlore.dev>
In-Reply-To: <32979@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979/commits/d80a767cc7f0b2346055a0b61958e39c82569f5f
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/rhvoice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/rhvoice/default.nix b/pkgs/applications/audio/rhvoice/default.nix
index 4422972092bb..6cd4b29be109 100644
--- a/pkgs/applications/audio/rhvoice/default.nix
+++ b/pkgs/applications/audio/rhvoice/default.nix
@@ -2,7 +2,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "rhvoice";
+  name = "rhvoice-${version}";
   #version = "2017-09-24";
   version = "0.5";
 
