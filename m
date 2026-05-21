From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] syzkaller: fix version date
Date: Thu, 21 May 2026 14:28:07 +0000
Message-ID: <522675.patch.01200cf90062@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/01200cf90062fc65d7c4d89e75bf5ca1b73ddf06
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google/syzkaller/commit/67d7ec0a69193b2acbb8cdb5109d5505a9128ac5 was made at 2025-01-09
---
 pkgs/by-name/sy/syzkaller/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/syzkaller/package.nix b/pkgs/by-name/sy/syzkaller/package.nix
index 278d68fd7b04..530708edf4b0 100644
--- a/pkgs/by-name/sy/syzkaller/package.nix
+++ b/pkgs/by-name/sy/syzkaller/package.nix
@@ -18,7 +18,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "syzkaller";
-  version = "0-unstable-2024-01-09";
+  version = "0-unstable-2025-01-09";
 
   src = fetchFromGitHub {
     owner = "google";
