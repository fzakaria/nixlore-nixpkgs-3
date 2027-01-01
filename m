From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oath-toolkit: 2.6.15 -> 2.6.16
Date: Fri, 01 Jan 2027 20:03:36 +0000
Message-ID: <610263.patch.62bac0b8d78e@nixpkgs.nixlore.dev>
In-Reply-To: <610263@nixpkgs.nixlore.dev>
References: <610263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610263/commits/62bac0b8d78ea24f26be4f13d6cca87e580624c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101200336.C0w4XI0970o881ryY7xcLTIgHOi-UvtgT_HzXF97FbY@z>

---
 pkgs/by-name/oa/oath-toolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oath-toolkit/package.nix b/pkgs/by-name/oa/oath-toolkit/package.nix
index 2082ffd4deb3..f3ddf20d9f09 100644
--- a/pkgs/by-name/oa/oath-toolkit/package.nix
+++ b/pkgs/by-name/oa/oath-toolkit/package.nix
@@ -14,11 +14,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "oath-toolkit";
-  version = "2.6.15";
+  version = "2.6.16";
 
   src = fetchurl {
     url = "mirror://savannah/oath-toolkit/oath-toolkit-${finalAttrs.version}.tar.gz";
-    hash = "sha256-itJKqf8TwO3z78JXPZDoXPi1zn6CwIBCV0wVkfnZHqo=";
+    hash = "sha256-1D7I+X5usbQ7wH4KauYvNVxS6y1EM/MyHXYxv7RXuPc=";
   };
 
   buildInputs = [ securityDependency ];
