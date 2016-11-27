From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f3: corrected version number
Date: Sun, 27 Nov 2016 14:54:27 +0000
Message-ID: <20751.patch.0a77fc86b274@nixpkgs.nixlore.dev>
In-Reply-To: <20751@nixpkgs.nixlore.dev>
References: <20751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20751/commits/0a77fc86b27412671215bcc7450fbd45f9fbfa04
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/f3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/f3/default.nix b/pkgs/tools/filesystems/f3/default.nix
index 0ea8b1b89867..4af076e8f2cd 100644
--- a/pkgs/tools/filesystems/f3/default.nix
+++ b/pkgs/tools/filesystems/f3/default.nix
@@ -2,7 +2,7 @@
 , parted, udev
 }:
 let
-  version = "unstable-2016-11-26";
+  version = "6.0-2016.11.16-unstable";
 in
 stdenv.mkDerivation rec {
   name = "f3-${version}";
