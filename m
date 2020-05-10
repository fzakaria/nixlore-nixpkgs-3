From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-direnv: add myself as maintainer
Date: Sun, 10 May 2020 09:22:49 +0000
Message-ID: <87475.patch.886f9fc37e96@nixpkgs.nixlore.dev>
In-Reply-To: <87475@nixpkgs.nixlore.dev>
References: <87475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87475/commits/886f9fc37e967826eefd6f9054fac1acc77088dd
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-direnv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
index 299550aa0cbf..cff7df1801f7 100644
--- a/pkgs/tools/misc/nix-direnv/default.nix
+++ b/pkgs/tools/misc/nix-direnv/default.nix
@@ -31,5 +31,6 @@ stdenv.mkDerivation rec {
     homepage    = "https://github.com/nix-community/nix-direnv";
     license     = licenses.mit;
     platforms   = platforms.unix;
+    maintainers = with maintainers; [ mic92 ];
   };
 }
