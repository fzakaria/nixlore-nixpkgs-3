From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getdata: 0.12.0 -> 0.12.1
Date: Wed, 23 Dec 2026 05:02:51 +0000
Message-ID: <606274.patch.f5681fa8229b@nixpkgs.nixlore.dev>
In-Reply-To: <606274@nixpkgs.nixlore.dev>
References: <606274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606274/commits/f5681fa8229b1bcd512615c75b0c09d4a2f805b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/getdata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/getdata/package.nix b/pkgs/by-name/ge/getdata/package.nix
index d7cdea60e21a..8e677840f2fe 100644
--- a/pkgs/by-name/ge/getdata/package.nix
+++ b/pkgs/by-name/ge/getdata/package.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "getdata";
-  version = "0.12.0";
+  version = "0.12.1";
   src = fetchFromGitHub {
     owner = "ketiltrout";
     repo = "getdata";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-WwWUfzeTZaW+PDLHIjZia0eXg9zrxqM5O0GYWNX6zMY=";
+    sha256 = "sha256-q2IgpRaGcY7HbIsKQrH649BdcYZN3tsCjWhOXleBniA=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
