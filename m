From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waves: 0.1.51 -> 0.1.52
Date: Sun, 20 Dec 2026 07:23:51 +0000
Message-ID: <604961.patch.6227c6c711f6@nixpkgs.nixlore.dev>
In-Reply-To: <604961@nixpkgs.nixlore.dev>
References: <604961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604961/commits/6227c6c711f65b0caa4a66e2a4ccb32300a506bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waves/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waves/package.nix b/pkgs/by-name/wa/waves/package.nix
index b73184e6c25a..0c979a8bd65b 100644
--- a/pkgs/by-name/wa/waves/package.nix
+++ b/pkgs/by-name/wa/waves/package.nix
@@ -10,16 +10,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "waves";
-  version = "0.1.51";
+  version = "0.1.52";
 
   src = fetchFromGitHub {
     owner = "llehouerou";
     repo = "waves";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N+FEfYB8e7cdPbyGnwaOYrUUP/lvN4AAk+MsktIIkd0=";
+    hash = "sha256-h+Xnob4/oT/sPcEsQu28Y4y2z7yQn6ri3Z9BmrfQD/g=";
   };
 
-  vendorHash = "sha256-CpAkWIJZJokJZhGMtr2h/aXDRV1JIsf3nVhNV5U0Bg0=";
+  vendorHash = "sha256-tfHsLvRJ/Wvtvo4Zx3K1Be2VirUOaBO7eYJQHGy6tIg=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
