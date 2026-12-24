From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genext2fs: 1.5.0 -> 1.7.3
Date: Thu, 24 Dec 2026 09:16:12 +0000
Message-ID: <606825.patch.1dec74a49dfa@nixpkgs.nixlore.dev>
In-Reply-To: <606825@nixpkgs.nixlore.dev>
References: <606825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606825/commits/1dec74a49dfaf33be0cc1c8059995e51d5afb837
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genext2fs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/genext2fs/package.nix b/pkgs/by-name/ge/genext2fs/package.nix
index 9969bab78027..f924a7fd2f2a 100644
--- a/pkgs/by-name/ge/genext2fs/package.nix
+++ b/pkgs/by-name/ge/genext2fs/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "genext2fs";
-  version = "1.5.0";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "bestouff";
     repo = "genext2fs";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-9LAU5XuCwwEhU985MzZ2X+YYibvyECULQSn9X2jdj5I=";
+    sha256 = "sha256-nQ9euSQMf1E7V7E34R2zu65/re//2YOPYPxSXHoFmAE=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
