From: "Adam Bell" <agbell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Atom: updated to 0.207.0
Date: Mon, 08 Jun 2015 23:59:59 +0000
Message-ID: <8239.patch.5a5886b589a2@nixpkgs.nixlore.dev>
In-Reply-To: <8239@nixpkgs.nixlore.dev>
References: <8239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8239/commits/5a5886b589a2d88f7b7ecd91d519f0d36119f9d7
X-GitHub-Login: adamgordonbell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index 31142efcc89a..bf4c91c80b1b 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -16,11 +16,11 @@ let
   };
 in stdenv.mkDerivation rec {
   name = "atom-${version}";
-  version = "0.187.0";
+  version = "0.207.0";
 
   src = fetchurl {
     url = "https://github.com/atom/atom/releases/download/v${version}/atom-amd64.deb";
-    sha256 = "0s6173dg5m52zc8kqwlgjn113d84cskrv9v29fb0nrvwvkv2xzmw";
+    sha256 = "1f5plqmcwrb0hqq6v4aw37xl5fcm3a2s2qab8263rx3dhgb0cxx8";
     name = "${name}.deb";
   };
 
